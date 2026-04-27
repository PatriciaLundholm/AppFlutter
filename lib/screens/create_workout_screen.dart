import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../models/workout.dart';
import '../models/exercise.dart';

class CreateWorkoutScreen extends StatefulWidget {
  const CreateWorkoutScreen({super.key});

  @override
  State<CreateWorkoutScreen> createState() => _CreateWorkoutScreenState();
}

class _CreateWorkoutScreenState extends State<CreateWorkoutScreen> {
  final TextEditingController nameController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  String selectedBodyPart = "Legs";

  List<String> selectedExerciseIds = [];

  void toggleExercise(String id) {
    setState(() {
      if (selectedExerciseIds.contains(id)) {
        selectedExerciseIds.remove(id);
      } else {
        selectedExerciseIds.add(id);
      }
    });
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  void saveWorkout() {
    final box = Hive.box<Workout>('workouts');

    final workout = Workout(
      id: DateTime.now().toString(),
      name: nameController.text,
      date: selectedDate,
      bodyPart: selectedBodyPart,
      exerciseIds: selectedExerciseIds,
    );

    box.add(workout);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final exerciseBox = Hive.box<Exercise>('exercises');

    final allExercises = exerciseBox.values.toList();

    final filteredExercises = allExercises
        .where((e) => e.workoutId == selectedBodyPart || e.workoutId.isEmpty)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Skapa pass")),

      floatingActionButton: FloatingActionButton(
        onPressed: saveWorkout,
        child: const Icon(Icons.check),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Passnamn"),
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Text("Datum: ${selectedDate.toLocal().toString().split(' ')[0]}"),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: pickDate,
                  child: const Text("Välj"),
                ),
              ],
            ),

            const SizedBox(height: 12),

            DropdownButton<String>(
              value: selectedBodyPart,
              items: const [
                DropdownMenuItem(value: "Legs", child: Text("Legs")),
                DropdownMenuItem(value: "Chest", child: Text("Chest")),
                DropdownMenuItem(value: "Back", child: Text("Back")),
              ],
              onChanged: (value) {
                setState(() {
                  selectedBodyPart = value!;
                  selectedExerciseIds.clear();
                });
              },
            ),

            const SizedBox(height: 20),

            const Text(
              "Övningar:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            ...filteredExercises.map((exercise) {
              final isSelected = selectedExerciseIds.contains(exercise.id);

              return ListTile(
                title: Text(exercise.name),
                trailing: Icon(
                  isSelected
                      ? Icons.check_circle
                      : Icons.circle_outlined,
                  color: isSelected ? Colors.green : null,
                ),
                onTap: () => toggleExercise(exercise.id),
              );
            }),
          ],
        ),
      ),
    );
  }
}
