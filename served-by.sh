#!/bin/bash
# Tag every response with the node that served it, then hand over to the WordPress entrypoint.
NODE="${GRAVILIS_NODE:-$(cat /etc/hostname)}"
echo "Header always set X-Served-By \"${NODE}\"" > /etc/apache2/conf-enabled/served-by.conf
( sleep 20; /usr/local/bin/setup-store.sh >/proc/1/fd/1 2>&1 ) &
exec docker-entrypoint.sh "$@"
