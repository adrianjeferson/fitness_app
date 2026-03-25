<?php
include 'db.php';

$user_id = $_GET['user_id'];

$sql = "
SELECT s.id AS set_id,ws.id as session_id, ws.date, e.name, s.reps, s.weight, s.set_order
FROM workout_sessions ws
JOIN workout_exercises we ON ws.id = we.workout_session_id
JOIN exercises e ON we.exercise_id = e.id
JOIN sets s ON we.id = s.workout_exercise_id
WHERE ws.user_id = ?
ORDER BY ws.date DESC, s.set_order ASC
";

$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $user_id);
$stmt->execute();

$result = $stmt->get_result();

$data = [];

while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

echo json_encode($data);
?>