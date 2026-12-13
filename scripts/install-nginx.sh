
#!/bin/bash
set -eux

apt-get update -y
apt-get install -y nginx

cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>NEXTops Application</title>
</head>
<body>
    <h1>NEXTops is running!</h1>
    <p>Deployed on Azure Linux VM Scale Set.</p>
</body>
</html>
EOF

cat > /etc/nginx/sites-available/default <<'EOF'
server {
    listen 80 default_server;
    listen [::]:80 default_server;

    root /var/www/html;
    index index.html;

    location = /health {
        default_type text/plain;
        return 200 "healthy";
    }

    location / {
        try_files $uri $uri/ =404;
    }
}
EOF

systemctl enable nginx
systemctl restart nginx
