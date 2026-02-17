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

