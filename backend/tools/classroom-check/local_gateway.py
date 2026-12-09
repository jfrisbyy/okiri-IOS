import http.server
import pathlib
import sys
import urllib.error
import urllib.request

upstreams = {"/auth/v1": sys.argv[1], "/rest/v1": sys.argv[2]}

opener = urllib.request.build_opener(urllib.request.ProxyHandler({}))


class LocalGateway(http.server.BaseHTTPRequestHandler):
    def log_message(self, *args):
        pass
    def forward(self):
        prefix = next((p for p in upstreams if self.path.startswith(p + "/")), None)
        if prefix is None:
            self.send_error(404)
            return
        data = self.rfile.read(int(self.headers.get("Content-Length", "0"))) or None
        headers = {
            key: value for key, value in self.headers.items()
            if key.lower() not in ("host", "connection", "content-length")
        }
        request = urllib.request.Request("http://127.0.0.1:" + upstreams[prefix] + self.path[len(prefix):], data=data,
                                         headers=headers, method=self.command)
        try:
            response = opener.open(request, timeout=10)
        except urllib.error.HTTPError as error:
            response = error
        with response:
            body = response.read()
            self.send_response(response.code)
            self.send_header("Content-Type", response.headers.get("Content-Type", "application/json"))
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            self.wfile.write(body)
    do_GET = do_POST = do_PUT = do_DELETE = forward

server = http.server.ThreadingHTTPServer(("127.0.0.1", 0), LocalGateway)
pathlib.Path(sys.argv[3]).write_text(str(server.server_port))
server.serve_forever()
