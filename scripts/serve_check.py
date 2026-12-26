"""Check the launcher when browsers reuse a connection or leave one open."""
import socket
from threading import Thread
from http.client import HTTPConnection
from http.server import HTTPServer
from serve import GameFiles, HOST


class TestHandler(GameFiles):
    def setup(self):
        super().setup()
        self.connection.settimeout(0.3)

    def log_message(self, message, *args):
        self.server.messages.append(message % args)

    def do_GET(self):
        if self.path == "/slow":
            raise TimeoutError("interrupted GET")
        super().do_GET()


def check():
    with HTTPServer((HOST, 0), TestHandler) as server:
        server.messages = []
        server.timeout = 3
        def handle(exchange):
            thread = Thread(target=server.handle_request)
            thread.start()
            with socket.create_connection(server.server_address, timeout=3) as conn:
                exchange(conn)
                assert not conn.recv(1)
            thread.join(timeout=4)
            assert not thread.is_alive()

        handle(lambda conn: None)
        def reuse(conn):
            client = HTTPConnection(*server.server_address)
            client.sock = conn
            for _ in range(2):
                client.request("GET", "/")
                response = client.getresponse()
                assert response.status == 200 and b'LEGO Creator' in response.read()
                assert client.sock is conn
        handle(reuse)
        assert not server.messages, server.messages
        handle(lambda conn: conn.sendall(b"GET /slow HTTP/1.0\r\n\r\n"))
        assert len(server.messages) == 1 and "interrupted GET" in server.messages[0]
    print("Silent idle connections, repeated loads and reporting of a stalled GET passed")


if __name__ == "__main__":
    check()
