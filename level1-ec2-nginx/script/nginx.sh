#!/bin/bash

echo "Simulating EC2 boot process....."

docker run -d -p 80:80 nginx:latest

echo "Nginx server is up and running on port 80"

