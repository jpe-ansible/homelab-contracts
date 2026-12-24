# bao_approle_cli

Installs the shared `bao-approle` executable at `bao_approle_cli_dest` (default `/usr/local/bin/bao-approle`).
Requires `curl` and `jq` on the target; the role checks for both and does not install packages.

`revoke-self` and `gh-token` accept HTTPS addresses or HTTP addresses on `127.0.0.1`, `localhost`, or `[::1]`.

`gh-token` leaves the OpenBao login in place after a successful request: OpenBao revokes a GitHub installation token
together with the login that requested it. The GitHub token is therefore valid until the login's TTL, at most one hour.
After a failed request `gh-token` revokes the login.
