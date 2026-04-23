<?php
define('APP_ENV', getenv('APP_ENV') ?: 'development');
define('APP_NAME', 'MindBridge');
define('APP_URL', getenv('APP_URL') ?: 'http://localhost/mindbridge_v2');
define('DB_HOST', getenv('DB_HOST') ?: '127.0.0.1');
define('DB_PORT', getenv('DB_PORT') ?: '3306');
define('DB_NAME', getenv('DB_NAME') ?: 'mindbridge');
define('DB_USER', getenv('DB_USER') ?: 'root');
define('DB_PASS', getenv('DB_PASS') ?: '');
define('DB_CHARSET', 'utf8mb4');
define('JWT_SECRET', getenv('JWT_SECRET') ?: 'CHANGE_THIS_SECRET_32_CHARS_MIN!!');
define('UPLOAD_DIR', dirname(__DIR__, 2) . '/uploads/');
define('MAX_FILE_SIZE', 10 * 1024 * 1024);

if (APP_ENV === 'development') {
    ini_set('display_errors', 1);
    error_reporting(E_ALL);
} else {
    ini_set('display_errors', 0);
    error_reporting(0);
}

date_default_timezone_set('Europe/Paris');

// Security headers
header('X-Content-Type-Options: nosniff');
header('X-Frame-Options: SAMEORIGIN');
header('X-XSS-Protection: 1; mode=block');
header('Referrer-Policy: strict-origin-when-cross-origin');

require_once __DIR__ . '/db.php';
require_once __DIR__ . '/helpers.php';
