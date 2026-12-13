#!/bin/sh
# yusea-nas: Alist on Railway. Sets the admin password once from
# ALIST_ADMIN_PASSWORD (flag file on the volume prevents resets),
# then serves on port 5244 with data on the Railway volume.
set -e
DATA=/opt/alist/data
mkdir -p "$DATA"
if [ -n "$ALIST_ADMIN_PASSWORD" ] && [ ! -f "$DATA/.admin_password_set" ]; then
  if /opt/alist/alist admin set "$ALIST_ADMIN_PASSWORD" --data "$DATA"; then
    touch "$DATA/.admin_password_set"
  fi
fi
exec /opt/alist/alist server --data "$DATA"
