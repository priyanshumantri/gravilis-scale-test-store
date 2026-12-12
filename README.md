# Gravilis scale test store

WordPress + WooCommerce test app for Gravilis auto-scaling tests. Needs `WORDPRESS_DB_HOST`, `WORDPRESS_DB_USER`,
`WORDPRESS_DB_PASSWORD`, `WORDPRESS_DB_NAME`, `STORE_URL`, `STORE_ADMIN_PASSWORD`. Health check: `/health.php`.
Every response carries `X-Served-By` with the node that served it. Not for production use.
