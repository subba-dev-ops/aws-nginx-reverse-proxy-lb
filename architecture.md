# AWS Nginx Reverse Proxy / Load Balancer Lab

## Overview

This project demonstrates an Nginx-based reverse proxy acting as a software load balancer in front of two Apache (httpd) backend servers hosted on AWS EC2 instances.[web:6]

## Components

- 1 × Nginx EC2 instance (public IP, acts as reverse proxy / load balancer).
- 2 × Backend EC2 instances running Apache httpd serving simple HTML pages.

## High-level Architecture

Client → Nginx EC2 (public) → Backend1 (private)  
                             └→ Backend2 (private)

Nginx uses an `upstream` block to define a backend pool and round-robin load balancing by default.[web:10]

### Health and failure handling

- The `upstream backend` block uses `max_fails` and `fail_timeout` so that if a backend fails multiple times within a short window, Nginx marks it as temporarily unavailable and stops sending traffic to it.
- A `/health` location is exposed on the Nginx server using `stub_status` to show basic Nginx stats (active connections, handled requests, etc.).

### Weighted load balancing

- The `upstream backend` block uses `weight` to control traffic distribution between backends.
- Example: `backend1` uses `weight=3` and `backend2` uses `weight=1`, so backend1 receives a higher share of requests.


## Steps (Summary)

1. Launch three EC2 instances in the same VPC:
   - nginx-server
   - backend1
   - backend2

2. On backend1 and backend2:
   - Install `httpd`.
   - Place unique `index.html` files.

3. On nginx-server:
   - Install `nginx`.
   - Configure `/etc/nginx/conf.d/reverse-proxy.conf` with upstream pointing to backend1 and backend2 private IPs.
   - Reload Nginx.

4. Access the Nginx server public IP in a browser:
   - Refresh to see responses alternate between Backend 1 and Backend 2.
