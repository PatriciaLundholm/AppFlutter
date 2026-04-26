import 'package:flutter/material.dart';
import '../models/workout.dart';

class CreateWorkoutScreen extends StatefulWidget {
  const CreateWorkoutScreen({super.key});

  @override
  State<CreateWorkoutScreen> createState() => _CreateWorkoutScreenState();
}

class _CreateWorkoutScreenState extends State<CreateWorkoutScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController bodyPartController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  List<String> exercises = [];

  // 👉 välj datum
  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  // 👉 lägg till övning
  void addExercise() {
    showDialog(
      context: context,
      builder: (context) {
        String exerciseName = '';

        return AlertDialog(
          title: const Text('Lägg till övning'),
          content: TextField(
            onChanged: (value) {
              exerciseName = value;
            },
            decoration: const InputDecoration(hintText: 'T.ex. Bänkpress'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Avbryt'),
            ),
            TextButton(
              onPressed: () {
                if (exerciseName.isNotEmpty) {
                  setState(() {
                    exercises.add(exerciseName);
                  });
                }
                Navigator.pop(context);
              },
              child: const Text('Lägg till'),
            ),
          ],
        );
      },
    );
  }

  // 👉 spara pass
  void saveWorkout() {
    final workout = Workout(
      name: nameController.text,
      bodyPart: bodyPartController.text,
      date: selectedDate,
      exercises: exercises,
    );

    // TODO: spara globalt senare

    print(workout.name); // test

    Navigator.pop(context); // 👉 tillbaka till meny
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Skapa pass')),
      floatingActionButton: FloatingActionButton(
        onPressed: addExercise,
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // namn
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Passnamn'),
            ),

            const SizedBox(height: 12),

            // kroppsdel
            TextField(
              controller: bodyPartController,
              decoration: const InputDecoration(labelText: 'Kroppsdel'),
            ),

            const SizedBox(height: 12),

            // datum
            Row(
              children: [
                Text(
                  'Datum: ${selectedDate.toLocal().toString().split(' ')[0]}',
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: pickDate,
                  child: const Text('Välj datum'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text('Övningar:', style: TextStyle(fontSize: 18)),

            const SizedBox(height: 10),

            // lista med övningar
            ...exercises.map((e) => ListTile(title: Text(e))),

            const SizedBox(height: 20),

            // spara
            ElevatedButton(
              onPressed: saveWorkout,
              child: const Text('Spara pass'),
            ),
          ],
        ),
      ),
    );
  }
}
