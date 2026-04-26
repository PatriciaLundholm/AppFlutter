import 'package:flutter/material.dart';
import '../models/exercise.dart';

class ExerciseDetailScreen extends StatelessWidget {
  final Exercise exercise;

  ExerciseDetailScreen({required this.exercise});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(exercise.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(exercise.name, style: TextStyle(fontSize: 24)),
            SizedBox(height: 10),
            Text('Reps: ${exercise.reps}'),
            SizedBox(height: 10),
            Text(exercise.description),
          ],
        ),
      ),
    );
  }
}
