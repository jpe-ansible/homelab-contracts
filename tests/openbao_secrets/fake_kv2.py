#!/usr/bin/env python3
"""Local stand-in for the OpenBao and ntfy calls made by openbao_secrets tests.

Test-only. It implements the subset the role depends on: X-Vault-Token checks,
AppRole login for the read path, KV v2 reads on any mount (200, or 404 for absent and
soft-deleted secrets, with metadata for the latter; 403 for any path under a
forbidden/ segment), check-and-set writes (cas must equal the current version; 0 means
absent), token lookup-self, sys/capabilities-self and token revoke-self. It records
every request so the playbook can assert what was sent.

The /_test/ endpoints are for the playbook only: seed a secret, read state, alerts and
the request log, arm write and token lookup-self failures and capability denials, and
shut down. Revocation is recorded, not enforced.
"""

import argparse
import json
import threading
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from typing import Any

STATE = {}  # data path -> {"version": int, "data": dict or None}
LOG = []  # one entry per request, oldest first
ALERTS = []  # ntfy messages, without any OpenBao values
ARMED = {"fail_next_write": False, "deny_lookup_self": 0, "deny_capabilities": 0}
HEALTH = {"status": 200}

TOKENS = {
    "writer-ok": {
        "policies": ["default", "test-write"],
        "identity_policies": [],
        "renewable": False,
        "orphan": True,
        "ttl": 300,
    },
    "writer-converge": {
        "policies": ["default", "ansible-converge"],
        "identity_policies": [],
        "renewable": False,
        "orphan": True,
        "ttl": 300,
    },
    "writer-extra-policy": {
        "policies": ["default", "test-write", "other"],
        "identity_policies": [],
        "renewable": False,
        "orphan": True,
        "ttl": 300,
    },
    "writer-renewable": {
        "policies": ["default", "test-write"],
        "identity_policies": [],
        "renewable": True,
        "orphan": True,
        "ttl": 300,
    },
    "writer-revoke-fails": {
        "policies": ["default", "test-write"],
        "identity_policies": [],
        "renewable": False,
        "orphan": True,
        "ttl": 300,
    },
    "writer-caps-bad": {
        "policies": ["default", "test-write"],
        "identity_policies": [],
        "renewable": False,
        "orphan": True,
        "ttl": 300,
    },
    # Read-path identities. "reader-token" is what the AppRole login below returns;
    # "issuer-token" is what the flow-lock stand-in prints.
    "reader-token": {
        "policies": ["default", "read-all"],
        "identity_policies": [],
        "renewable": False,
        "orphan": True,
        "ttl": 300,
    },
    "issuer-token": {
        "policies": ["default", "read-all"],
        "identity_policies": [],
        "renewable": False,
        "orphan": True,
        "ttl": 300,
    },
}

# AppRole role_id/secret_id pairs the login accepts, and the outcome of each.
APPROLE_LOGINS = {
    ("reader", "reader-secret"): ("ok", "reader-token"),
    ("cidr", "cidr-secret"): ("cidr", None),
    ("publisher", "publisher-secret"): ("ok", "writer-ok"),
}


def capabilities_for(token, path):
    if token == "writer-caps-bad":
        return ["read"]
    if "/metadata/" in path:
        return ["read"]
    return ["create", "read", "update"]


class Handler(BaseHTTPRequestHandler):
    server_version = "fake-kv2"

    def log_message(self, format: str, *args: Any) -> None:
        # The base class writes one stderr line per request. The playbook asserts on
        # /_test/state instead, so the line is dropped.
        del format, args

    def _send(self, status, body=None):
        raw = b"" if body is None else json.dumps(body).encode()
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(raw)))
        self.end_headers()
        self.wfile.write(raw)

    def _body(self):
        length = int(self.headers.get("Content-Length") or 0)
        if not length:
            return {}
        return json.loads(self.rfile.read(length) or b"{}")

    def _token(self):
        return self.headers.get("X-Vault-Token", "")

    def _record(self, method, path, **extra):
        entry = {"method": method, "path": path, "token": self._token()}
        entry.update(extra)
        LOG.append(entry)

    def do_GET(self):
        if self.path.startswith("/_test/"):
            return self._test_get()
        path = self.path.split("?")[0]
        if path == "/v1/sys/health":
            self._record("GET", path)
            return self._send(HEALTH["status"], {"sealed": HEALTH["status"] != 200})
        token = self._token()
        if token not in TOKENS:
            self._record("GET", path)
            return self._send(403, {"errors": ["permission denied"]})
        if path == "/v1/auth/token/lookup-self":
            self._record("GET", path)
            if ARMED["deny_lookup_self"] > 0:
                ARMED["deny_lookup_self"] -= 1
                return self._send(403, {"errors": ["permission denied"]})
            return self._send(200, {"data": TOKENS[token]})
        if path.startswith("/v1/") and "/data/" in path:
            data_path = path[len("/v1/"):]
            self._record("GET", data_path)
            if "/forbidden/" in data_path:
                return self._send(403, {"errors": ["permission denied"]})
            entry = STATE.get(data_path)
            if entry is None:
                return self._send(404, {"errors": []})
            if entry.get("fail_reads", 0) > 0:
                entry["fail_reads"] -= 1
                return self._send(500, {"errors": ["local node not active but active cluster node not found"]})
            if "response_body" in entry:
                return self._send(200, entry["response_body"])
            if entry["data"] is None:
                return self._send(404, {"data": {"data": None, "metadata": {"version": entry["version"]}}})
            return self._send(200, {"data": {"data": entry["data"], "metadata": {"version": entry["version"]}}})
        self._record("GET", path)
        return self._send(404, {"errors": ["unsupported by fake"]})

    def do_POST(self):
        if self.path.startswith("/_test/"):
            return self._test_post()
        path = self.path.split("?")[0]
        if path == "/ntfy":
            length = int(self.headers.get("Content-Length") or 0)
            message = self.rfile.read(length).decode()
            ALERTS.append({
                "body": message,
                "title": self.headers.get("Title", ""),
                "priority": self.headers.get("Priority", ""),
                "tags": self.headers.get("Tags", ""),
            })
            self._record("POST", path)
            return self._send(200, {})
        token = self._token()
        body = self._body()
        if path == "/v1/auth/approle/login":
            self._record("POST", path)
            outcome = APPROLE_LOGINS.get((str(body.get("role_id", "")), str(body.get("secret_id", ""))))
            if outcome is None:
                return self._send(400, {"errors": ["invalid role or secret ID"]})
            kind, client_token = outcome
            if kind == "cidr":
                return self._send(403, {"errors": ["source address is outside the CIDR restrictions bound to this role"]})
            return self._send(200, {"auth": {"client_token": client_token}})
        if token not in TOKENS:
            self._record("POST", path)
            return self._send(403, {"errors": ["permission denied"]})
        if path == "/v1/auth/token/revoke-self":
            self._record("POST", path)
            return self._send(500 if token == "writer-revoke-fails" else 204)
        if path == "/v1/sys/capabilities-self":
            self._record("POST", path)
            if ARMED["deny_capabilities"] > 0:
                ARMED["deny_capabilities"] -= 1
                return self._send(200, {"data": {p: ["deny"] for p in body.get("paths", [])}})
            caps = {p: capabilities_for(token, p) for p in body.get("paths", [])}
            return self._send(200, {"data": caps})
        if path.startswith("/v1/secret/data/"):
            data_path = path[len("/v1/"):]
            cas = (body.get("options") or {}).get("cas")
            self._record("POST", data_path, cas=cas, keys=sorted((body.get("data") or {}).keys()))
            if ARMED["fail_next_write"]:
                ARMED["fail_next_write"] = False
                return self._send(400, {"errors": ["check-and-set parameter did not match the current version"]})
            entry = STATE.get(data_path)
            current = entry["version"] if entry else 0
            if cas is not None and int(cas) != current:
                return self._send(400, {"errors": ["check-and-set parameter did not match the current version"]})
            version = current + 1
            STATE[data_path] = {"version": version, "data": dict(body.get("data") or {})}
            return self._send(200, {"data": {"version": version}})
        self._record("POST", path)
        return self._send(404, {"errors": ["unsupported by fake"]})

    def _test_get(self):
        if self.path == "/_test/state":
            return self._send(200, {"state": STATE, "log": LOG})
        if self.path == "/_test/alerts":
            return self._send(200, {"alerts": ALERTS})
        return self._send(404, {"errors": ["no such test endpoint"]})

    def _test_post(self):
        body = self._body()
        if self.path == "/_test/seed":
            STATE[body["path"]] = {
                "version": int(body.get("version", 1)),
                "data": body.get("data"),
                "fail_reads": int(body.get("fail_reads", 0)),
                **({"response_body": body["response_body"]} if "response_body" in body else {}),
            }
            return self._send(200, {})
        if self.path == "/_test/log-reset":
            LOG.clear()
            ALERTS.clear()
            ARMED["deny_lookup_self"] = 0
            ARMED["deny_capabilities"] = 0
            return self._send(200, {})
        if self.path == "/_test/arm-write-failure":
            ARMED["fail_next_write"] = True
            return self._send(200, {})
        if self.path == "/_test/arm-lookup-self-denial":
            ARMED["deny_lookup_self"] = int(body.get("count", 0))
            return self._send(200, {})
        if self.path == "/_test/arm-capabilities-denial":
            ARMED["deny_capabilities"] = int(body.get("count", 0))
            return self._send(200, {})
        if self.path == "/_test/health-status":
            HEALTH["status"] = int(body["status"])
            return self._send(200, {})
        if self.path == "/_test/shutdown":
            self._send(200, {})
            threading.Thread(target=self.server.shutdown, daemon=True).start()
            return None
        return self._send(404, {"errors": ["no such test endpoint"]})


def main():
    parser = argparse.ArgumentParser(description="Local stand-in for the OpenBao and ntfy calls in openbao_secrets tests.")
    parser.add_argument("--port", type=int, required=True)
    args = parser.parse_args()
    server = ThreadingHTTPServer(("127.0.0.1", args.port), Handler)
    server.serve_forever()


if __name__ == "__main__":
    main()
