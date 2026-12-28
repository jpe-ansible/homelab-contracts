"""Serve files as the tier inventories of an S3 bucket: fake_s3.py PORT FILE..."""

import sys
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path
from urllib.parse import urlsplit

objects = {f"ansible_inventory/{Path(name).name}": Path(name).read_bytes() for name in sys.argv[2:]}
listing = (
    "<ListBucketResult><IsTruncated>false</IsTruncated>"
    + "".join(f"<Contents><Key>{key}</Key></Contents>" for key in objects)
    + "</ListBucketResult>"
).encode()


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        reply = objects.get(urlsplit(self.path).path.partition("/test-inventory/")[2], listing)
        self.send_response(200)
        self.send_header("Content-Length", str(len(reply)))
        self.send_header("ETag", '"fixture"')
        self.end_headers()
        if self.command == "GET":
            self.wfile.write(reply)

    do_HEAD = do_GET


HTTPServer(("127.0.0.1", int(sys.argv[1])), Handler).serve_forever()
