#!/bin/bash

# 1. Enter the project directory
cd /home/ubuntu/Projects/nginx-proxy

# 2. Stop the Nginx Proxy to free up Port 80
docker compose stop

# 3. Run Certbot to renew the certificates
docker run --rm --name certbot   -p 80:80   -v "/home/ubuntu/Projects/nginx-proxy/certs:/etc/letsencrypt"   certbot/certbot renew

# 4. Use 'up -d' to ensure the proxy is definitely running
docker compose up -d
