<?php
// Local XAMPP defaults are retained; Render/TiDB credentials come from environment variables.
$host = getenv('DB_HOST') ?: getenv('TIDB_HOST') ?: 'localhost';
$db = getenv('DB_NAME') ?: getenv('TIDB_DATABASE') ?: 'portfolio_db';
$user = getenv('DB_USER') ?: getenv('TIDB_USER') ?: 'root';
$pass = getenv('DB_PASSWORD') ?: getenv('TIDB_PASSWORD') ?: '';
$port = (int) (getenv('DB_PORT') ?: getenv('TIDB_PORT') ?: 3306);
$charset = 'utf8mb4';

$dsn = "mysql:host={$host};port={$port};dbname={$db};charset={$charset}";
$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES => false,
];

// TiDB Cloud requires TLS. Point DB_SSL_CA to the CA bundle path when needed.
$sslCa = getenv('DB_SSL_CA') ?: getenv('TIDB_SSL_CA') ?: '';
if ($sslCa !== '' && defined('PDO::MYSQL_ATTR_SSL_CA')) {
    $options[PDO::MYSQL_ATTR_SSL_CA] = $sslCa;
}

try {
    $pdo = new PDO($dsn, $user, $pass, $options);
} catch (PDOException $e) {
    error_log('Database connection failed: ' . $e->getMessage());
    http_response_code(500);
    exit('Database connection failed. Check the database environment variables and TLS settings.');
}
