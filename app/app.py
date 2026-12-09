import json
import os
from http.server import BaseHTTPRequestHandler, HTTPServer


VERSION = os.environ.get("APP_VERSION", "dev01")
PORT = int(os.environ.get("PORT", "8080"))


class PlatformPulseHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/":
            status, content_type = 200, "text/html; charset=utf-8"
            body = b"<h1>Platform Pulse</h1><p>Deployment playground is running.</p>"
        elif self.path in ("/healthz", "/readyz"):
            status, content_type = 200, "application/json"
            body = b'{"status":"ok"}'
        elif self.path == "/version":
            status, content_type = 200, "application/json"
            body = json.dumps({"version": VERSION}).encode("utf-8")
        else:
            status, content_type = 404, "application/json"
            body = b'{"error":"not found"}'

        self.send_response(status)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(body)))
        self.send_header("X-Content-Type-Options", "nosniff")
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, format_string, *args):
        print("%s - %s" % (self.address_string(), format_string % args), flush=True)


if __name__ == "__main__":
    server = HTTPServer(("0.0.0.0", PORT), PlatformPulseHandler)
    print("Platform Pulse listening on port %s" % PORT, flush=True)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        server.server_close()
