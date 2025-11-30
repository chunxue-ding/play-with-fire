#!/bin/bash

# 部署到云服务器的脚本
SERVER_USER="your_username"
SERVER_IP="your_server_ip"
SERVER_PATH="/var/www/html/playwithfire"

echo "开始部署PlayWithFire到云服务器..."

# 创建远程目录
ssh $SERVER_USER@$SERVER_IP "mkdir -p $SERVER_PATH"

# 上传文件
rsync -avz --delete web_build/ $SERVER_USER@$SERVER_IP:$SERVER_PATH/

# 设置权限
ssh $SERVER_USER@$SERVER_IP "chmod -R 755 $SERVER_PATH"

echo "部署完成！"
echo "访问地址: http://$SERVER_IP/playwithfire"