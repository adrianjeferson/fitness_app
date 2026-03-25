<?php
include 'db.php';

$data = json_decode(file_get_contents("php://input"));

$set_id = $data->set_id;
$user_id = $data->user_id;

// Ensure the set belongs to the user
$sql = "
DELETE s FROM sets s
JOIN workout_exercises we ON s.workout_exercise_id = we.id
JOIN workout_sessions ws ON we.workout_session_id = ws.id
WHERE s.id = ? AND ws.user_id = ?
";

$stmt = $conn->prepare($sql);
$stmt->bind_param("ii", $set_id, $user_id);

if ($stmt->execute() && $stmt->affected_rows > 0) {
    echo json_encode([
        "status" => "success",
        "message" => "Set deleted"
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => "Not allowed or not found"
    ]);
}
?>