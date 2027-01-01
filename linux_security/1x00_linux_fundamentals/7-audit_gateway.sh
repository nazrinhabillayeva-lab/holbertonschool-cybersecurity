#!/bin/bash

auditor="$1"

cat <<'EOF' > /usr/local/bin/audit-read-secret
#!/bin/bash
cat /var/www/html/secret_config.php
EOF

chown root:root /usr/local/bin/audit-read-secret
chmod 755 /usr/local/bin/audit-read-secret

echo "$1  ALL=(root) NOPASSWD: /usr/local/bin/audit-read-secret" > /etc/sudoers.d/audit_gateway

chmod 440 /etc/sudoers.d/audit_gateway
