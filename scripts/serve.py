"""Run the built game on loopback, preserving the browser's save origin."""
import argparse
from http.client import HTTPConnection, HTTPException
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import unquote, urlsplit
import webbrowser

HOST = "127.0.0.1"
BUILD = Path(__file__).resolve().parents[1] / "dist"
FORMATS = {".bin", ".film", ".json", ".pdf", ".png", ".ttf", ".wav"}


class GameFiles(SimpleHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=str(BUILD), **kwargs)

    def setup(self):
        super().setup()
        self.connection.settimeout(20)

    def handle(self):
        # Skipping an opening film can cancel an in-flight download.
        try:
            super().handle()
        except ConnectionError:
            self.close_connection = True

    def handle_one_request(self):
        # A browser can leave a connection idle after a response, or open
        # one before it needs a file. Distinguish this from a stalled GET.
        self.raw_requestline = b""
        super().handle_one_request()

    def log_error(self, message, *args):
        if not self.raw_requestline and len(args) == 1 and isinstance(args[0], TimeoutError):
            return
        super().log_error(message, *args)

    def log_request(self, *args):
        pass

    def send_head(self):
        if self.headers.get("Host") != f"{HOST}:{self.server.server_port}":
            return self.send_error(403)
        try:
            path = unquote(urlsplit(self.path).path)
            if path == "/":
                path = "/index.html"
            parts = path.split("/")
            allowed = path == "/index.html" or (
                len(parts) >= 3 and (
                    parts[1] == "art" and Path(path).suffix in FORMATS or
                    parts[1] == "assets" and Path(path).suffix in {".js", ".css"}
                )
            )
            if not allowed or parts[0] or any(not p or p.startswith(".") for p in parts[1:]):
                return self.send_error(404)
            file = BUILD.joinpath(*parts[1:])
            if not file.is_file() or not file.resolve().is_relative_to(BUILD):
                return self.send_error(404)
        except (OSError, ValueError, RuntimeError):
            return self.send_error(404)
        return super().send_head()

    def end_headers(self):
        self.send_header("X-Content-Type-Options", "nosniff")
        self.send_header("Cross-Origin-Resource-Policy", "same-origin")
        self.send_header("Cache-Control", "no-cache")
        super().end_headers()


def running(port):
    connection = HTTPConnection(HOST, port, timeout=2)
    try:
        connection.request("GET", "/")
        response = connection.getresponse()
        body = response.read(8192)
        return response.status == 200 and b'<title>LEGO Creator</title>' in body and b'id="world"' in body
    except (HTTPException, OSError):
        return False
    finally:
        connection.close()


def start(port, launch):
    try:
        server = ThreadingHTTPServer((HOST, port), GameFiles)
    except OSError as exc:
        if not running(port):
            raise SystemExit(f"Creator cannot use port {port}. {exc}") from exc
        print("Using the existing Creator server.")
        server = None
    if server:
        port = server.server_port
        if not all((BUILD / f).is_file() for f in ("index.html","art/library.bin","art/native.bin")):
            server.server_close()
            raise SystemExit("The web build is missing. Import the disc, then run npm run build.")
    url = f"http://{HOST}:{port}/"
    print(url, flush=True)
    if launch:
        webbrowser.open(url)
    if server:
        with server:
            print("Leave this window open while playing. Press Control-C here to stop.",flush=True)
            try:
                server.serve_forever()
            except KeyboardInterrupt:
                pass


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--port", type=int, default=5173)
    parser.add_argument("--no-open", action="store_true")
    options = parser.parse_args()
    start(options.port, not options.no_open)
