<?php
include 'db.php';

$data = json_decode(file_get_contents("php://input"));

$session_id = $data->session_id;
$exercise_id = $data->exercise_id;

$sql = "SELECT id FROM workout_exercises 
        WHERE workout_session_id = ? AND exercise_id = ?";

$stmt = $conn->prepare($sql);
$stmt->bind_param("ii", $session_id, $exercise_id);
$stmt->execute();

$result = $stmt->get_result();

if ($row = $result->fetch_assoc()) {
    echo json_encode([
        "status" => "success",
        "workout_exercise_id" => $row["id"]
    ]);
    exit;
}

$sql = "INSERT INTO workout_exercises (workout_session_id, exercise_id)
        VALUES (?, ?)";

$stmt = $conn->prepare($sql);
$stmt->bind_param("ii", $session_id, $exercise_id);

if ($stmt->execute()) {
    echo json_encode([
        "status" => "success",
        "workout_exercise_id" => $stmt->insert_id
    ]);
} else {
    echo json_encode([
        "status" => "error"
    ]);
}
?>