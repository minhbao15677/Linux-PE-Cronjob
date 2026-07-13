#!/bin/bash
set -e

touch /var/log/backup.log
chmod 644 /var/log/backup.log

exec cron -f
