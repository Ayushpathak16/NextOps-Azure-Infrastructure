

#!/bin/bash

set -e

echo "=================================="
echo " Starting NEXTops Deployment"
echo "=================================="

APP_DIR="/opt/nextops"

# Update packages
echo "Updating system packages..."
sudo apt-get update -y

# Install required packages
echo "Installing required packages..."
sudo apt-get install -y nginx python3 python3-pip python3-venv git

# Create application directory
echo "Creating application directory..."
sudo mkdir -p "$APP_DIR"
sudo chown -R "$USER":"$USER" "$APP_DIR"

# Configure Nginx
echo "Configuring Nginx..."

sudo tee /etc/nginx/sites-available/nextops > /dev/null <<'EOF'
server {
    listen 80 default_server;
    server_name _;

    location = /health {
        default_type text/plain;
        return 200 "healthy";
    }

    location / {
        root /var/www/html;
        index index.html;
        try_files $uri $uri/ =404;
    }
}
EOF

sudo ln -sf /etc/nginx/sites-available/nextops /etc/nginx/sites-enabled/nextops

sudo rm -f /etc/nginx/sites-enabled/default

# Validate Nginx configuration
sudo nginx -t

# Start and enable Nginx
sudo systemctl enable nginx
sudo systemctl restart nginx

echo "=================================="
echo " NEXTops Deployment Preparation Complete"
echo "=================================="
