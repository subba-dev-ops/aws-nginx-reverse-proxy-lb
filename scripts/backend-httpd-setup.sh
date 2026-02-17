#!/bin/bash
set -e

# Install Apache (httpd)
sudo yum install -y httpd

# Enable and start httpd
sudo systemctl enable httpd
sudo systemctl start httpd

# Place index.html (different file on each backend)
# For backend1:
# echo "Hello from Backend 1 (App1)" | sudo tee /var/www/html/index.html

# For backend2:
# echo "Hello from Backend 2 (App2)" | sudo tee /var/www/html/index.html

