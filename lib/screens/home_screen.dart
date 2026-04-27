import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/workout.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? selectedWorkoutId;

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Workout>('workouts');
    final workouts = box.values.toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Gym App")),
      body: Column(
        children: [
          DropdownButton<String>(
            value: selectedWorkoutId,
            hint: const Text("Select workout"),
            items: workouts.map((w) {
              return DropdownMenuItem(
                value: w.id,
                child: Text(w.name),
              );
            }).toList(),
            onChanged: (value) {
              setState(() => selectedWorkoutId = value);
            },
          ),
        ],
      ),
    );
  }
}
