<?php
header("Content-Type: application/json");

include 'db.php';

$data = json_decode(file_get_contents("php://input"));

$workout_exercise_id = $data->workout_exercise_id;
$reps = $data->reps;
$weight = $data->weight;


$sql = "SELECT IFNULL(MAX(set_order), 0) + 1 AS next_set 
        FROM sets 
        WHERE workout_exercise_id = ?";

$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $workout_exercise_id);
$stmt->execute();

$result = $stmt->get_result();
$row = $result->fetch_assoc();

$next_set = $row['next_set'];


$sql = "INSERT INTO sets (workout_exercise_id, reps, weight, set_order)
        VALUES (?, ?, ?, ?)";

$stmt = $conn->prepare($sql);
$stmt->bind_param(
  "iidi",
  $workout_exercise_id,
  $reps,
  $weight,
  $next_set
);

if ($stmt->execute()) {
    echo json_encode(["status" => "success"]);
} else {
    echo json_encode(["status" => "error", "message" => $stmt->error]);
}
?>