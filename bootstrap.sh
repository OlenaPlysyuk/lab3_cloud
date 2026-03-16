#!/bin/bash
set -eux

apt-get update
apt-get install -y apache2

WEB_PORT="${web_port}"
SERVER_NAME="${server_name}"
DOCUMENT_ROOT="${document_root}"
VM_NAME="${vm_name}"

mkdir -p "$${DOCUMENT_ROOT}"

cat > "$${DOCUMENT_ROOT}/index.html" <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Lab 3 Variant 16</title>
</head>
<body>
  <h1>Azure Terraform Lab 3</h1>
  <p>Variant: 16</p>
  <p>VM Name: $${VM_NAME}</p>
  <p>ServerName: $${SERVER_NAME}</p>
  <p>DocumentRoot: $${DOCUMENT_ROOT}</p>
  <p>Apache Port: $${WEB_PORT}</p>
</body>
</html>
EOF

chown -R www-data:www-data "$${DOCUMENT_ROOT}"
chmod -R 755 "$${DOCUMENT_ROOT}"

sed -i "s/Listen 80/Listen $${WEB_PORT}/" /etc/apache2/ports.conf

cat > /etc/apache2/sites-available/lab3.conf <<EOF
<VirtualHost *:$${WEB_PORT}>
    ServerName $${SERVER_NAME}
    DocumentRoot $${DOCUMENT_ROOT}

    <Directory $${DOCUMENT_ROOT}>
        Options Indexes FollowSymLinks
        AllowOverride All
        Require all granted
    </Directory>

    ErrorLog \$${APACHE_LOG_DIR}/lab3_error.log
    CustomLog \$${APACHE_LOG_DIR}/lab3_access.log combined
</VirtualHost>
EOF

a2dissite 000-default.conf || true
a2ensite lab3.conf

grep -q "^ServerName $${SERVER_NAME}$" /etc/apache2/apache2.conf || echo "ServerName $${SERVER_NAME}" >> /etc/apache2/apache2.conf

systemctl enable apache2
systemctl restart apache2
