#!/usr/bin/env python3
import http.server
import subprocess
import json
import time

def check_service(name, cmd):
    try:
        result = subprocess.run(cmd, shell=True, capture_output=True, timeout=3)
        return {"name": name, "status": "up" if result.returncode == 0 else "down"}
    except Exception:
        return {"name": name, "status": "down"}

class Handler(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/api/status":
            checks = [
                check_service("MariaDB", "mariadb-admin ping -h mariadb --silent 2>/dev/null"),
                check_service("Redis", "redis-cli -h redis ping 2>/dev/null | grep -q PONG"),
                check_service("WordPress", "curl -sf http://wordpress:9000 -o /dev/null 2>/dev/null || curl -sf --resolve nbilyj.42.fr:443:nginx https://nbilyj.42.fr -k -o /dev/null 2>/dev/null"),
                check_service("NGINX", "curl -sk https://nginx:443 -o /dev/null 2>/dev/null"),
            ]
            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.end_headers()
            self.wfile.write(json.dumps(checks).encode())
        else:
            try:
                with open("/var/www/monitoring/index.html", "rb") as f:
                    content = f.read()
                self.send_response(200)
                self.send_header("Content-Type", "text/html")
                self.end_headers()
                self.wfile.write(content)
            except FileNotFoundError:
                self.send_response(404)
                self.end_headers()

    def log_message(self, format, *args):
        pass

if __name__ == "__main__":
    server = http.server.HTTPServer(("0.0.0.0", 8888), Handler)
    print("Monitoring server running on port 8888")
    server.serve_forever()
