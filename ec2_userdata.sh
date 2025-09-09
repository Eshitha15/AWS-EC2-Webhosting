#!/bin/bash
# Update packages
yum update -y

# Install Apache (httpd)
yum install -y httpd

# Start Apache service
systemctl start httpd

# Enable Apache on boot
systemctl enable httpd

# Create a simple index.html page
echo "Hello, EC2 Web Server is running on Free Tier!" > /var/www/html/index.html
