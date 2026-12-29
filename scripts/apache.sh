#!/bin/bash
# Run on web-apache (Amazon Linux 2023)
set -e
sudo dnf update -y
sudo dnf install -y httpd
sudo systemctl enable --now httpd
echo "<h1>Hello from Apache</h1>" | sudo tee /var/www/html/index.html
