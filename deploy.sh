#!/bin/bash
# Runs on the EC2 server: get the latest code and restart the website.
set -e
cd "$(dirname "$0")"
git pull --ff-only
sudo docker build -t site .
sudo docker rm -f site 2>/dev/null || true
sudo docker run -d --name site --restart unless-stopped -p 80:80 site
echo "Deployed successfully"
