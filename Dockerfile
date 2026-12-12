# Test store for Gravilis auto-scaling: WordPress + WooCommerce baked into the image,
# so every new node runs the same code. Data lives in the external MySQL database.
FROM wordpress:6.7-php8.3-apache
RUN apt-get update && apt-get install -y --no-install-recommends less default-mysql-client unzip curl \
 && rm -rf /var/lib/apt/lists/* \
 && curl -fsSL -o /usr/local/bin/wp https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
 && chmod +x /usr/local/bin/wp \
 && curl -fsSL -o /tmp/woo.zip https://downloads.wordpress.org/plugin/woocommerce.9.4.3.zip \
 && unzip -q /tmp/woo.zip -d /usr/src/wordpress/wp-content/plugins/ && rm /tmp/woo.zip \
 && chown -R www-data:www-data /usr/src/wordpress/wp-content/plugins \
 && a2enmod headers
COPY served-by.sh /usr/local/bin/served-by.sh
COPY setup-store.sh /usr/local/bin/setup-store.sh
COPY health.php /usr/src/wordpress/health.php
RUN chmod +x /usr/local/bin/served-by.sh /usr/local/bin/setup-store.sh
ENTRYPOINT ["/usr/local/bin/served-by.sh"]
CMD ["apache2-foreground"]
