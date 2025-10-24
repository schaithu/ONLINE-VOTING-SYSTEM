<?php
// Local development DB connection for XAMPP/MAMP (adjust as needed)
$db_host = 'localhost';
$db_user = 'root';
$db_pass = ''; // default XAMPP MySQL password is empty
$db_name = 'votesystem';

try {
    $conn = new PDO("mysql:host=$db_host;dbname=$db_name;charset=utf8", $db_user, $db_pass);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    die('DB Connection failed: ' . $e->getMessage());
}
