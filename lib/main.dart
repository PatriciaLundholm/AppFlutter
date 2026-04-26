import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gym App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ExerciseListScreen(),
    );
  }
}

class ExerciseListScreen extends StatelessWidget {
  const ExerciseListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final exercises = ["Bench Press", "Squat", "Deadlift"];

    return Scaffold(
      appBar: AppBar(title: const Text("My Workouts")),
      body: ListView.builder(
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(exercises[index]),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseDetailScreen(name: exercises[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ExerciseDetailScreen extends StatelessWidget {
  final String name;

  const ExerciseDetailScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: const Center(child: Text("Här loggar du sets 👇")),
    );
  }
}
