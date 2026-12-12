<?php
// Health check for the load balancer: 200 when PHP can reach the database.
$host = getenv('WORDPRESS_DB_HOST'); $user = getenv('WORDPRESS_DB_USER'); $pass = getenv('WORDPRESS_DB_PASSWORD'); $db = getenv('WORDPRESS_DB_NAME');
mysqli_report(MYSQLI_REPORT_OFF);
$c = @mysqli_connect($host, $user, $pass, $db);
if (!$c) { http_response_code(503); echo "db down\n"; exit; }
echo "ok\n";
