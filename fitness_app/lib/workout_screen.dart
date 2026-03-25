import 'package:flutter/material.dart';
import 'api_service.dart';
import 'add_set_screen.dart';

class WorkoutScreen extends StatefulWidget {
  final int sessionId;

  WorkoutScreen({required this.sessionId});

  @override
  _WorkoutScreenState createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  List exercises = [];
  TextEditingController search = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadExercises();
  }

  void loadExercises() async {
    var res = await ApiService.searchExercises("");
    setState(() {
      exercises = res;
    });
  }

  void searchExercises() async {
    var res = await ApiService.searchExercises(search.text);
    setState(() {
      exercises = res;
    });
  }

  void selectExercise(int id) async {
    var res = await ApiService.addExercise(widget.sessionId, id);
    print("ADD EXERCISE RESPONSE:");
  print(res);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddSetScreen(
          workoutExerciseId: res["workout_exercise_id"],
        ),
      ),
    );
  }

  String getImage(name) {
    if (name.toLowerCase().contains("bench")) return 'assets/images/bench.jpg';
    if (name.toLowerCase().contains("squat")) return 'assets/images/squat.jpg';
    if (name.toLowerCase().contains("lat")) return 'assets/images/lat.jpg';
    if (name.toLowerCase().contains("bicep")) return 'assets/images/bicep.jpg';
    if (name.toLowerCase().contains("shoulder")) return 'assets/images/shoulder.jpg';
    return 'assets/images/fitnesslogo.png';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Workout"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: search,
              onChanged: (value) => searchExercises(),
              decoration: InputDecoration(
                hintText: "Search exercise",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 15),

            Expanded(
              child: ListView.builder(
                itemCount: exercises.length,
                itemBuilder: (_, i) {
                  return GestureDetector(
                    onTap: () => selectExercise(exercises[i]["id"]),
                    child: Card(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                      child: InkWell(
                        onTap: () => selectExercise(exercises[i]["id"]),
                        borderRadius: BorderRadius.circular(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Padding(
                              padding: EdgeInsets.all(12),
                              child: Text(
                                exercises[i]["name"],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            ClipRRect(
                              borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(12),
                              ),
                              child: Image.asset(
                                getImage(exercises[i]["name"]),
                                width: double.infinity,
                                height: 160,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}