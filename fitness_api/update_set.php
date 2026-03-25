<?php
include 'db.php';

$data = json_decode(file_get_contents("php://input"));

$set_id = $data->set_id;
$reps = $data->reps;
$weight = $data->weight;
$set_order = $data->set_order;
$user_id = $data->user_id;

$sql = "
UPDATE sets s
JOIN workout_exercises we ON s.workout_exercise_id = we.id
JOIN workout_sessions ws ON we.workout_session_id = ws.id
SET s.reps = ?, s.weight = ?, s.set_order = ?
WHERE s.id = ? AND ws.user_id = ?
";

$stmt = $conn->prepare($sql);
$stmt->bind_param("idiii", $reps, $weight, $set_order, $set_id, $user_id);

if ($stmt->execute() && $stmt->affected_rows > 0) {
    echo json_encode([
        "status" => "success",
        "message" => "Set updated"
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => "Not allowed or not found"
    ]);
}
?>