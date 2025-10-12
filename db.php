<?php
$servername = "localhost";
$username = "root";
$password = ""; // ปกติ XAMPP root ไม่มี password
$dbname = "OblivionRemasteredDB";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>