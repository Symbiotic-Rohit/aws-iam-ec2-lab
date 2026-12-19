# 5. Install a web server and deploy HTML

```bash
sudo dnf update -y
sudo dnf install -y httpd
sudo systemctl start httpd
sudo systemctl enable httpd
```

Deploy the sample site from your machine:
```bash
./scripts/deploy.sh lab-key.pem <public-ip>
```
Or write a page directly:
```bash
echo "<h1>Hello from my EC2 server!</h1>" | sudo tee /var/www/html/index.html
```

Open `http://<public-ip>` (use `http`, not `https`).

## Troubleshooting
- Page not loading: confirm port 80 is open and `sudo systemctl status httpd` is active.
- 403 error: `sudo chmod 644 /var/www/html/index.html`.
