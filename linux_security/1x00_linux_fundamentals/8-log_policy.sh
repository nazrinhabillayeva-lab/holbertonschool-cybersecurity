#!/bin/bash
chown root:$2 $1
chmod 2750 $1
echo "$1/*.log {
daily
rotate 7
missingok
notifempty
create 0640 root $2
}" > /etc/logrotate.d/app
chmod 644 /etc/logrotate.d/app
