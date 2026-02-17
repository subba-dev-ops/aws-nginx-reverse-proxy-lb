#!/bin/bash
set -e

# Install Nginx
sudo yum install -y nginx

# Enable and start Nginx
sudo systemctl enable nginx
sudo systemctl start nginx

# Copy reverse proxy config (assumes you upload this repo to /tmp/aws-nginx-reverse-proxy-lb)
sudo cp /tmp/aws-nginx-reverse-proxy-lb/nginx/reverse-proxy.conf /etc/nginx/conf.d/reverse-proxy.conf

# Test and reload Nginx
sudo nginx -t
sudo systemctl reload nginx

