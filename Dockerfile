# Test store for Gravilis auto-scaling: WordPress + WooCommerce baked into the image,
# so every new node runs the same code. Data lives in the external MySQL database.
# Built on php:apache (not the wordpress image) so there is no VOLUME: nothing is kept on a node.
FROM php:8.3-apache
ADD --chmod=0755 https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions /usr/local/bin/
RUN install-php-extensions mysqli gd intl zip exif opcache bcmath \
 && apt-get update && apt-get install -y --no-install-recommends less default-mysql-client unzip curl \
 && rm -rf /var/lib/apt/lists/* \
 && curl -fsSL -o /usr/local/bin/wp https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
 && chmod +x /usr/local/bin/wp \
 && curl -fsSL -o /tmp/wp.tgz https://wordpress.org/wordpress-6.7.1.tar.gz \
 && tar -xzf /tmp/wp.tgz -C /var/www/html --strip-components=1 && rm /tmp/wp.tgz \
 && curl -fsSL -o /tmp/woo.zip https://downloads.wordpress.org/plugin/woocommerce.9.4.3.zip \
 && unzip -q /tmp/woo.zip -d /var/www/html/wp-content/plugins/ && rm /tmp/woo.zip \
 && a2enmod headers rewrite \
 && printf 'opcache.memory_consumption=96\nopcache.validate_timestamps=0\nmemory_limit=256M\n' > /usr/local/etc/php/conf.d/store.ini
COPY wp-config.php health.php /var/www/html/
COPY htaccess /var/www/html/.htaccess
COPY served-by.sh setup-store.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/served-by.sh /usr/local/bin/setup-store.sh \
 && chown -R www-data:www-data /var/www/html
ENTRYPOINT ["/usr/local/bin/served-by.sh"]
CMD ["apache2-foreground"]
