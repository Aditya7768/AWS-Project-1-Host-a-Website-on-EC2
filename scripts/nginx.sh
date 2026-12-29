#!/bin/bash
# Run on web-nginx (Amazon Linux 2023)
set -e
sudo dnf update -y
sudo dnf install -y nginx
sudo systemctl enable --now nginx
echo "<h1>Hello from Nginx</h1>" | sudo tee /usr/share/nginx/html/index.html
