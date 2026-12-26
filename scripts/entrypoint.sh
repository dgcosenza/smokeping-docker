#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -gt 0 ]; then
  exec "$@"
fi

mkdir -p /config/config.d /data/__cgi /run/smokeping /var/cache/smokeping/images /var/lib/nginx/body /var/log/nginx

if [ ! -f /config/config.d/General ]; then
  cp -a /defaults-smokeping/config.d/. /config/config.d/
  for f in config basepage.html smokemail tmail smokeping_secrets; do
    [ -e "/defaults-smokeping/$f" ] && cp -a "/defaults-smokeping/$f" "/config/$f"
  done
fi

sed -i 's|^datadir.*|datadir  = /data|' /config/config.d/pathnames
sed -i 's|^dyndir.*|dyndir = /data/__cgi|' /config/config.d/pathnames
sed -i 's/^syslogfacility/#syslogfacility/' /config/config.d/General

rm -rf /etc/smokeping
ln -s /config /etc/smokeping
chmod 600 /config/smokeping_secrets 2>/dev/null || true
chown -R smokeping:www-data /config /data /run/smokeping /var/cache/smokeping
chmod -R g+rwX /data /run/smokeping /var/cache/smokeping

/usr/sbin/smokeping --check

rm -f /run/smokeping/fcgiwrap.sock
/usr/bin/spawn-fcgi -s /run/smokeping/fcgiwrap.sock -M 0660 -u www-data -g www-data -- /usr/sbin/fcgiwrap

/usr/sbin/smokeping --config=/etc/smokeping/config --nodaemon --logfile=/dev/stdout &
SP_PID=$!

/usr/sbin/nginx -c /etc/nginx/nginx.conf -g "daemon off;" &
NG_PID=$!

cleanup() {
  kill -TERM "$SP_PID" "$NG_PID" 2>/dev/null || true
  wait "$SP_PID" "$NG_PID" 2>/dev/null || true
}
trap 'cleanup; exit 0' TERM INT

rc=0
wait -n "$SP_PID" "$NG_PID" || rc=$?
cleanup
exit "$rc"
