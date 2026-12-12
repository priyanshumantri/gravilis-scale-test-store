#!/bin/bash
# One-time store setup in the shared database. Safe on every node: skips when already installed.
cd /var/www/html || exit 0
WP="wp --allow-root"
for i in $(seq 1 30); do $WP db check >/dev/null 2>&1 && break; sleep 5; done
if ! $WP core is-installed 2>/dev/null; then
  $WP core install --url="${STORE_URL:-http://localhost}" --title="Scale Test Store" \
    --admin_user=admin --admin_password="${STORE_ADMIN_PASSWORD:-change-me}" --admin_email=admin@example.com --skip-email
fi
$WP plugin is-active woocommerce 2>/dev/null || $WP plugin activate woocommerce
if [ "$($WP option get scale_test_products 2>/dev/null)" != "done" ]; then
  $WP option update scale_test_products running
  for i in $(seq 1 60); do
    $WP wc product create --user=admin --name="Test product $i" --type=simple --regular_price="$((10 + i)).00" \
      --description="$(printf 'Load test product %s. %.0s' $i $(seq 1 40))" --short_description="Product $i" >/dev/null 2>&1
  done
  $WP option update scale_test_products done
  $WP option update woocommerce_coming_soon no
fi
