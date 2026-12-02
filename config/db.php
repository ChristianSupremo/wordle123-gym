<?php
// config/db.php
ini_set('display_errors', '0');
ini_set('log_errors', '1');

 $host = 'localhost';
 $db_name = 'gym_db'; // Your database name
 $username = 'root';      // Your database username
 $password = '';          // Your database password
 $charset = 'utf8mb4';

 $dsn = "mysql:host=$host;dbname=$db_name;charset=$charset";
 $options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
    $pdo = new PDO($dsn, $username, $password, $options);
} catch (\PDOException $e) {
    error_log('Database connection failed (SQLSTATE ' . $e->getCode() . ')');
    http_response_code(500);
    exit('Database connection error. Please try again later.');
}