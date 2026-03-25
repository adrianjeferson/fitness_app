<?php
include 'db.php';

$data = json_decode(file_get_contents("php://input"));

$user_id = $data->user_id;

$sql = "SELECT id FROM workout_sessions 
        WHERE user_id = ? AND DATE(date) = CURDATE()";

$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $user_id);
$stmt->execute();

$result = $stmt->get_result();

if ($row = $result->fetch_assoc()) {
    echo json_encode([
        "status" => "success",
        "session_id" => $row["id"]
    ]);
    exit;
}

$sql = "INSERT INTO workout_sessions (user_id, date)
        VALUES (?, NOW())";

$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $user_id);

if ($stmt->execute()) {
    echo json_encode([
        "status" => "success",
        "session_id" => $stmt->insert_id
    ]);
} else {
    echo json_encode([
        "status" => "error"
    ]);
}
?>