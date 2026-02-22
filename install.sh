#!/bin/bash

# Update package information
sudo apt update

# Install nginx
sudo apt install nginx -y

# Start and enable nginx service
sudo systemctl start nginx
sudo systemctl enable nginx

# SSL with Let's Encrypt
sudo apt install certbot python3-certbot-nginx -y

# Configure Nginx for OpenClaw
sudo tee /etc/nginx/sites-available/openclaw <<EOF
server {
    listen 80;
    server_name YOUR_DOMAIN_OR_IP;

    location / {
        proxy_pass http://localhost:18789;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
EOF

# Link to sites-enabled
sudo ln -s /etc/nginx/sites-available/openclaw /etc/nginx/sites-enabled/

# Restart nginx
sudo systemctl restart nginx

# SSL configuration - requires domain
sudo certbot --nginx -d YOUR_DOMAIN_OR_IP --agree-tos --no-eff-email --email YOUR_EMAIL
