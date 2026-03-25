<?php
$host = "localhost";
$db_name = "fitness_app";
$username = "root";
$password = "";

$conn = new mysqli($host, $username, $password, $db_name);

if ($conn->connect_error) {
    die(json_encode(["status" => "error", "message" => "Connection failed"]));
}

$conn->set_charset("utf8");
?>