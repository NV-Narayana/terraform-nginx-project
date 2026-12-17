#!/bin/bash
set -euxo pipefail

dnf update -y
dnf install -y nginx

systemctl enable nginx
systemctl start nginx

cat > /usr/share/nginx/html/index.html <<'HTML_EOF'
${html}
HTML_EOF

chown nginx:nginx /usr/share/nginx/html/index.html
chmod 0644 /usr/share/nginx/html/index.html
