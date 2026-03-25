import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.0.2.2/fitness_api";

  static Future login(username, password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/login.php'),
      body: jsonEncode({
        "username": username,
        "password": password
      }),
    );
    return jsonDecode(res.body);
  }

  static Future register(username, email, password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/register.php'),
      body: jsonEncode({
        "username": username,
        "email": email,
        "password": password
      }),
    );
    return jsonDecode(res.body);
  }

  static Future startSession(userId) async {
    final res = await http.post(
      Uri.parse('$baseUrl/start_session.php'),
      body: jsonEncode({"user_id": userId}),
    );
    return jsonDecode(res.body);
  }

  static Future searchExercises(query) async {
    final res = await http.get(
      Uri.parse('$baseUrl/search_exercises.php?query=$query'),
    );
    return jsonDecode(res.body);
  }

  static Future addExercise(sessionId, exerciseId) async {
    final res = await http.post(
      Uri.parse('$baseUrl/add_exercise.php'),
      body: jsonEncode({
        "session_id": sessionId,
        "exercise_id": exerciseId
      }),
    );
    return jsonDecode(res.body);
  }

  static Future addSet(workoutExerciseId, reps, weight, order) async {
    final res = await http.post(
      Uri.parse('$baseUrl/add_set.php'),
      body: jsonEncode({
        "workout_exercise_id": workoutExerciseId,
        "reps": reps,
        "weight": weight,
        "set_order": order
      }),
    );
    return jsonDecode(res.body);
  }

  static Future getWorkouts(userId) async {
    final res = await http.get(
      Uri.parse('$baseUrl/get_workouts.php?user_id=$userId'),
    );
    return jsonDecode(res.body);
  }

  static Future updateSet(setId, reps, weight, order, userId) async {
  final res = await http.post(
    Uri.parse('$baseUrl/update_set.php'),
    body: jsonEncode({
      "set_id": setId,
      "reps": reps,
      "weight": weight,
      "set_order": order,
      "user_id": userId
      }),
    );
    return jsonDecode(res.body);
  }

  static Future deleteSet(setId, userId) async {
  final res = await http.post(
    Uri.parse('$baseUrl/delete_set.php'),
    body: jsonEncode({
      "set_id": setId,
      "user_id": userId
      }),
    );
    print("DELETE RESPONSE: ${res.body}");
    return jsonDecode(res.body);
  }
}