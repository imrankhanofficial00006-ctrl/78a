#!/bin/sh
set -e

APP=/var/www/html
DATA=/data

# Railway provides $PORT
PORT="${PORT:-80}"
sed -i "s/^Listen .*/Listen ${PORT}/" /etc/apache2/ports.conf
sed -i "s/<VirtualHost \*:[0-9]*>/<VirtualHost *:${PORT}>/" /etc/apache2/sites-available/000-default.conf

mkdir -p "$DATA/uploads"

# Seed uploads/.htaccess (blocks script execution) on first run
[ -e "$DATA/uploads/.htaccess" ] || cp "$APP/uploads/.htaccess" "$DATA/uploads/.htaccess"
rm -rf "$APP/uploads"
ln -s "$DATA/uploads" "$APP/uploads"

# Editable files: seed once, then keep on the volume
for f in head.txt ads.txt robots.txt; do
  [ -e "$DATA/$f" ] || cp "$APP/$f" "$DATA/$f"
  ln -sf "$DATA/$f" "$APP/$f"
done

# Installer output: link now (dangling until the installer creates them)
for f in config.php install.lock; do
  ln -sf "$DATA/$f" "$APP/$f"
done

chown -R www-data:www-data "$DATA"
exec docker-php-entrypoint "$@"
