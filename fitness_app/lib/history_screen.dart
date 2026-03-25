import 'package:flutter/material.dart';
import 'api_service.dart';

class HistoryScreen extends StatefulWidget {
  final int userId;

  HistoryScreen({required this.userId});

  @override
  _HistoryScreenState createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List data = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    var res = await ApiService.getWorkouts(widget.userId);
    setState(() {
      data = res;
    });
  }

  Map groupData() {
    Map grouped = {};

    for (var item in data) {
      String date = item["date"];
      String exercise = item["name"];

      grouped.putIfAbsent(date, () => {});
      grouped[date].putIfAbsent(exercise, () => []);
      grouped[date][exercise].add(item);
    }

    return grouped;
  }

  void editSet(set) {
    TextEditingController reps =
        TextEditingController(text: set["reps"].toString());
    TextEditingController weight =
        TextEditingController(text: set["weight"].toString());

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text("Edit Set"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: reps,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: "Reps"),
              ),
              TextField(
                controller: weight,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: "Weight"),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () async {
                await ApiService.updateSet(
                  set["set_id"],
                  int.parse(reps.text),
                  double.parse(weight.text),
                  set["set_order"],
                  widget.userId,
                );
                Navigator.pop(context);
                loadData();
              },
              child: Text("Save"),
            )
          ],
        );
      },
    );
  }

  String formatDate(String date) {
    DateTime d = DateTime.parse(date);
    DateTime now = DateTime.now();

    if (d.year == now.year &&
        d.month == now.month &&
        d.day == now.day) {
      return "Today";
    }

    DateTime yesterday = now.subtract(Duration(days: 1));
    if (d.year == yesterday.year &&
        d.month == yesterday.month &&
        d.day == yesterday.day) {
      return "Yesterday";
    }

    return "${d.year}-${d.month}-${d.day}";
  }

  @override
  Widget build(BuildContext context) {
    var grouped = groupData();

    return Scaffold(
      appBar: AppBar(
        title: Text("Workout History"),
        centerTitle: true,
      ),
      body: data.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.fitness_center, size: 50, color: Colors.grey),
                  SizedBox(height: 10),
                  Text("No workouts yet"),
                ],
              ),
            )
          : ListView(
              children: grouped.keys.map<Widget>((date) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Padding(
                      padding: EdgeInsets.all(12),
                      child: Text(
                        formatDate(date),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    ...grouped[date].keys.map<Widget>((exercise) {
                      return Card(
                        margin:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                        child: Padding(
                          padding: EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(
                                exercise,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 10),

                              ...grouped[date][exercise]
                                  .map<Widget>((set) {
                                return Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [

                                        Row(
                                          children: [
                                            Text("Set ${set["set_order"]}"),
                                            SizedBox(width: 10),
                                            Text("${set["reps"]} reps"),
                                            SizedBox(width: 10),
                                            Text("${set["weight"]} kg"),
                                          ],
                                        ),

                                        Row(
                                          children: [
                                            IconButton(
                                              icon: Icon(Icons.edit),
                                              onPressed: () =>
                                                  editSet(set),
                                            ),
                                            IconButton(
                                              icon: Icon(Icons.delete),
                                              onPressed: () async {
                                                await ApiService.deleteSet(
                                                  set["set_id"],
                                                  widget.userId,
                                                );
                                                loadData();
                                              },
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                    Divider()
                                  ],
                                );
                              }).toList()

                            ],
                          ),
                        ),
                      );
                    }).toList()
                  ],
                );
              }).toList(),
            ),
    );
  }
}