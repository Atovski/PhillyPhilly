#!/usr/bin/env bash
#
# One-time setup on the UKNode VPS (Ubuntu). Safe to run again.
#
#   curl -fsSL https://raw.githubusercontent.com/Atovski/PhillyPhilly/main/deploy/server-setup.sh | sudo bash
#
# - clones the `deploy` branch (built by GitHub Actions) into /var/www/phillyphilly
# - pulls it every 2 minutes from cron, so each push to main goes live by itself
# - installs the nginx site and gets a Let's Encrypt certificate
#
# Other sites on this server are left alone. An nginx config is only switched
# off if it serves nothing but phillyphilly.co.uk; it is backed up first.

set -euo pipefail

DOMAIN=phillyphilly.co.uk
REPO=https://github.com/Atovski/PhillyPhilly.git
RAW=https://raw.githubusercontent.com/Atovski/PhillyPhilly/main/deploy
WEBROOT=/var/www/phillyphilly
EMAIL=phillyphillysteak@gmail.com   # Let's Encrypt expiry notices
STAMP=$(date +%Y%m%d-%H%M%S)

[ "$(id -u)" = 0 ] || { echo "Run as root (sudo)."; exit 1; }

echo "==> Packages"
apt-get update -qq
apt-get install -y -qq --no-upgrade git nginx cron certbot python3-certbot-nginx >/dev/null
# Minimal VPS images ship without cron running; without it nothing pulls new builds.
systemctl enable --now cron >/dev/null 2>&1 || service cron start

echo "==> Site files"
if [ -d "$WEBROOT/.git" ]; then
  # GitHub is sometimes slow to answer from this host. Don't let that stop the
  # nginx and certificate steps below; cron picks the build up on its next run.
  if timeout 60 git -C "$WEBROOT" fetch -q --depth 1 origin deploy; then
    git -C "$WEBROOT" reset -q --hard origin/deploy
  else
    echo "    could not reach GitHub just now; cron retries every 2 minutes"
  fi
else
  if [ -e "$WEBROOT" ]; then
    mv "$WEBROOT" "$WEBROOT.bak-$STAMP"
    echo "    existing $WEBROOT moved to $WEBROOT.bak-$STAMP"
  fi
  git clone -q --depth 1 --branch deploy "$REPO" "$WEBROOT"
fi

cat > /etc/cron.d/phillyphilly <<EOF
*/2 * * * * root timeout 100 git -C $WEBROOT fetch -q --depth 1 origin deploy && git -C $WEBROOT reset -q --hard origin/deploy
EOF

echo "==> nginx"
for f in /etc/nginx/sites-enabled/* /etc/nginx/conf.d/*.conf; do
  [ -e "$f" ] || continue
  [ "$(basename "$f")" = phillyphilly ] && continue
  grep -qE "server_name[^;]*phillyphilly\.co\.uk" "$f" || continue
  others=$(grep -hoE "server_name[^;]*" "$f" | sed 's/server_name//' | tr ' \t' '\n\n' \
           | grep -vE '^$|^_$|^(www\.)?phillyphilly\.co\.uk$' || true)
  if [ -n "$others" ]; then
    echo "!! $f also serves: $others"
    echo "!! Remove the phillyphilly.co.uk server block from it by hand, then run this again."
    exit 1
  fi
  mkdir -p "/root/nginx-backup-$STAMP"
  cp -L "$f" "/root/nginx-backup-$STAMP/"
  rm "$f"
  echo "    disabled $f (copy in /root/nginx-backup-$STAMP/)"
done

mkdir -p /var/cache/nginx   # parent of the calendar proxy cache
curl -fsSL "$RAW/nginx.conf" -o /etc/nginx/sites-available/phillyphilly
ln -sf /etc/nginx/sites-available/phillyphilly /etc/nginx/sites-enabled/phillyphilly
if ! nginx -t; then
  rm /etc/nginx/sites-enabled/phillyphilly
  echo "!! nginx rejected the config; site left disabled, nothing reloaded."
  exit 1
fi
systemctl reload nginx

if command -v ufw >/dev/null && ufw status | grep -q "Status: active"; then
  ufw allow 'Nginx Full' >/dev/null
  echo "    firewall: opened 80/443"
fi

echo "==> HTTPS"
domains=(-d "$DOMAIN")
apex_ip=$(getent ahostsv4 "$DOMAIN" | awk 'NR==1{print $1}')
www_ip=$(getent ahostsv4 "www.$DOMAIN" | awk 'NR==1{print $1}')
if [ -n "$www_ip" ] && [ "$www_ip" = "$apex_ip" ]; then
  domains+=(-d "www.$DOMAIN")
else
  echo "    www.$DOMAIN does not point here yet; certificate covers $DOMAIN only."
  echo "    Run this script again once it does."
fi
certbot --nginx --non-interactive --agree-tos -m "$EMAIL" --redirect --expand "${domains[@]}"

echo "==> HTTP/2"
# certbot writes the 443 listeners without http2. Turning it on lets a page's
# ~20 files load over one connection. nginx 1.18 takes it on the listen line.
SITE=/etc/nginx/sites-available/phillyphilly
if grep -qE 'listen (\[::\]:)?443 ssl' "$SITE" && ! grep -q 'http2' "$SITE"; then
  cp "$SITE" "/root/phillyphilly-pre-http2-$STAMP"
  sed -i -E 's/listen (\[::\]:)?443 ssl/listen \1443 ssl http2/' "$SITE"
  if nginx -t; then
    systemctl reload nginx
    echo "    http2 on"
  else
    cp "/root/phillyphilly-pre-http2-$STAMP" "$SITE"
    nginx -t && systemctl reload nginx
    echo "!! nginx rejected http2; previous config restored, site unchanged"
  fi
fi

echo
echo "Done. https://$DOMAIN is live; pushes to main appear within ~3 minutes."
