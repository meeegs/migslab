import json
import threading
import unittest
from http.server import HTTPServer
from urllib.request import urlopen

from app import PlatformPulseHandler


class PlatformPulseTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.server = HTTPServer(("127.0.0.1", 0), PlatformPulseHandler)
        cls.thread = threading.Thread(target=cls.server.serve_forever, daemon=True)
        cls.thread.start()
        cls.base_url = "http://127.0.0.1:%s" % cls.server.server_port

    @classmethod
    def tearDownClass(cls):
        cls.server.shutdown()
        cls.thread.join()
        cls.server.server_close()

    def test_health_endpoints(self):
        for path in ("/healthz", "/readyz"):
            with self.subTest(path=path), urlopen(self.base_url + path) as response:
                self.assertEqual(response.status, 200)
                self.assertEqual(json.load(response)["status"], "ok")

    def test_version_endpoint(self):
        with urlopen(self.base_url + "/version") as response:
            self.assertEqual(response.status, 200)
            self.assertIn("version", json.load(response))

    def test_unknown_path_is_not_found(self):
        from urllib.error import HTTPError

        with self.assertRaises(HTTPError) as error:
            urlopen(self.base_url + "/missing")
        self.assertEqual(error.exception.code, 404)


if __name__ == "__main__":
    unittest.main()
