<?php
include 'db.php';

$query = $_GET['query'];

$sql = "SELECT * FROM exercises WHERE name LIKE ?";
$search = "%" . $query . "%";

$stmt = $conn->prepare($sql);
$stmt->bind_param("s", $search);
$stmt->execute();

$result = $stmt->get_result();

$data = [];

while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

echo json_encode($data);
?>