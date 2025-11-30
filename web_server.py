#!/usr/bin/env python3
import http.server
import socketserver
import os

# 设置端口
PORT = 8000

# 切换到web构建目录
os.chdir('web_build')

# 创建服务器
Handler = http.server.SimpleHTTPRequestHandler

print(f"启动本地服务器: http://localhost:{PORT}")
print("按 Ctrl+C 停止服务器")

with socketserver.TCPServer(("", PORT), Handler) as httpd:
    httpd.serve_forever()