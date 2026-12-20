<?php
declare(strict_types=1);

require_once __DIR__ . "/config.php";

return [
    "host" => defined('MAIL_HOST') ? MAIL_HOST : '',
    "port" => defined('MAIL_PORT') ? (int) MAIL_PORT : 587,
    "username" => defined('MAIL_USERNAME') ? MAIL_USERNAME : '',
    "password" => defined('MAIL_PASSWORD') ? MAIL_PASSWORD : '',
    "encryption" => defined('MAIL_ENCRYPTION') ? MAIL_ENCRYPTION : 'tls',
];
