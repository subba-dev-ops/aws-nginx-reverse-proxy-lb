# AWS Nginx Reverse Proxy / Software Load Balancer on EC2

This repo contains a hands-on lab where I configured Nginx as a reverse proxy and software load balancer in front of two Apache backend servers on AWS EC2.[web:6][web:10]

## What this project demonstrates

- Configuring Nginx as a reverse proxy with an `upstream` backend pool.
- Distributing HTTP traffic across multiple backend EC2 instances (round-robin).
- Using private IPs in a VPC for internal communication.
- Basic automation with shell scripts for repeatable setup.
- Basic failure handling using `max_fails` and `fail_timeout` on upstream servers.
- Weighted round-robin load balancing between backend instances.


## Architecture

- 1 × EC2 (nginx-server) – Nginx reverse proxy / load balancer, public IP.
- 2 × EC2 (backend1, backend2) – Apache httpd serving different HTML responses.

See `architecture.md` for more details.

## Technologies

- AWS EC2
- Nginx
- Apache httpd
- Amazon Linux / RHEL family
- Bash scripting

## How to reproduce

1. Launch 3 EC2 instances in the same VPC and security group (allow HTTP 80 from your IP or 0.0.0.0/0 for testing).

2. On backend1:
   - Install Apache:
     ```bash
     sudo yum install -y httpd
     sudo systemctl enable --now httpd
     echo "Hello from Backend 1 (App1)" | sudo tee /var/www/html/index.html
     ```
3. On backend2:
   - Repeat with a different message:
     ```bash
     sudo yum install -y httpd
     sudo systemctl enable --now httpd
     echo "Hello from Backend 2 (App2)" | sudo tee /var/www/html/index.html
     ```

4. On nginx-server:
   - Install Nginx:
     ```bash
     sudo yum install -y nginx
     sudo systemctl enable --now nginx
     ```
   - Create `/etc/nginx/conf.d/reverse-proxy.conf` based on `nginx/reverse-proxy.conf`, replacing backend private IPs as needed.
   - Test and reload:
     ```bash
     sudo nginx -t
     sudo systemctl reload nginx
     ```

5. Test:
   - Open the public IP of the nginx-server in a browser.
   - Refresh multiple times to see responses alternating between Backend 1 and Backend 2.

## Files in this repo

- `nginx/reverse-proxy.conf` – Nginx upstream and server configuration.
- `backend1/index.html` – Sample HTML page for backend1.
- `backend2/index.html` – Sample HTML page for backend2.
- `scripts/frontend-nginx-setup.sh` – Helper script to install and configure Nginx.
- `scripts/backend-httpd-setup.sh` – Helper script to install Apache on backend instances.
- `architecture.md` – Detailed architecture and explanation.

