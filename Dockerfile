FROM php:8.3-apache

RUN apt-get update \
 && apt-get install -y --no-install-recommends libonig-dev \
 && docker-php-ext-install pdo_mysql mbstring \
 && a2enmod rewrite headers expires \
 && rm -rf /var/lib/apt/lists/*

# Allow .htaccess (clean URLs) and silence ServerName warning
RUN printf '<Directory /var/www/html>\n  AllowOverride All\n  Require all granted\n</Directory>\nServerName localhost\n' \
      > /etc/apache2/conf-available/arcade.conf \
 && a2enconf arcade

COPY . /var/www/html/
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh \
 && chown -R www-data:www-data /var/www/html

# Persistent data (mount a Railway volume at /data)
VOLUME ["/data"]

ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["apache2-foreground"]
