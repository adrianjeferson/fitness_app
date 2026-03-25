<?php
include 'db.php';

$data = json_decode(file_get_contents("php://input"));

$workout_exercise_id = $data->workout_exercise_id;
$user_id = $data->user_id;

$sql = "
DELETE we FROM workout_exercises we
JOIN workout_sessions ws ON we.workout_session_id = ws.id
WHERE we.id = ? AND ws.user_id = ?
";

$stmt = $conn->prepare($sql);
$stmt->bind_param("ii", $workout_exercise_id, $user_id);

if ($stmt->execute() && $stmt->affected_rows > 0) {
    echo json_encode([
        "status" => "success",
        "message" => "Deleted successfully"
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => "Not allowed or not found"
    ]);
}
?>