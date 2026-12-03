<?php
declare(strict_types=1);

/**
 * Database and mail configuration.
 * Supports local Apache, Render and Aiven MySQL.
 *
 * Environment variables take priority over local defaults.
 * config.local.php can override defaults when environment
 * variables are not supplied.
 */

// Database configuration
$host = trim((string)(getenv("DB_HOST") ?: "127.0.0.1"));
$username = trim((string)(getenv("DB_USERNAME") ?: "root"));
$password = (string)(getenv("DB_PASSWORD") ?: "");
$database = trim((string)(getenv("DB_DATABASE") ?: "lost_found"));
$port = (int)(getenv("DB_PORT") ?: 3306);

// Mail configuration
$mail_host = trim((string)(getenv("MAIL_HOST") ?: "smtp.gmail.com"));
$mail_port = (int)(getenv("MAIL_PORT") ?: 587);
$mail_username = trim((string)(getenv("MAIL_USERNAME") ?: ""));
$mail_password = (string)(getenv("MAIL_PASSWORD") ?: "");
$mail_encryption = strtolower(
    trim((string)(getenv("MAIL_ENCRYPTION") ?: "tls"))
);

// Optional local configuration
$localConfigPath = __DIR__ . "/config.local.php";

if (is_file($localConfigPath)) {
    require $localConfigPath;
}

// Validate configuration
if ($host === "" || $username === "" || $database === "" || $port < 1 || $port > 65535) {
    error_log("Invalid database configuration.");
}
