#!/bin/bash
# Run on the EC2 instance (Amazon Linux 2023), or paste into "User data" at launch.
set -e
dnf update -y
dnf install -y httpd
systemctl start httpd
systemctl enable httpd

cat > /var/www/html/index.html <<'HTML'
<!DOCTYPE html>
<html><head><title>My EC2 Web Server</title></head>
<body><h1>Hello from my EC2 server!</h1></body></html>
HTML
