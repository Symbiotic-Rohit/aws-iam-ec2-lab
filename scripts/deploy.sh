#!/bin/bash
# Usage: ./scripts/deploy.sh path/to/key.pem <public-ip>
set -e
KEY="$1"; IP="$2"
[ -z "$KEY" ] || [ -z "$IP" ] && { echo "Usage: $0 key.pem public-ip"; exit 1; }
scp -i "$KEY" website/index.html ec2-user@"$IP":/tmp/index.html
ssh -i "$KEY" ec2-user@"$IP" "sudo mv /tmp/index.html /var/www/html/index.html"
echo "Deployed: http://$IP"
