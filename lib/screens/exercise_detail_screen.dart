import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/exercise.dart';
import '../models/set_entry.dart';

class ExerciseDetailScreen extends StatefulWidget {
  final Exercise exercise;

  const ExerciseDetailScreen({super.key, required this.exercise});

  @override
  State<ExerciseDetailScreen> createState() => _ExerciseDetailScreenState();
}

class _ExerciseDetailScreenState extends State<ExerciseDetailScreen> {
  final repsController = TextEditingController();
  final weightController = TextEditingController();

  void addSet() {
    final reps = int.parse(repsController.text);
    final weight = double.parse(weightController.text);

    final box = Hive.box<SetEntry>('sets');

    box.add(SetEntry(
      id: DateTime.now().toString(),
      exerciseId: widget.exercise.id,
      reps: reps,
      weight: weight,
    ));

    repsController.clear();
    weightController.clear();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<SetEntry>('sets');

    final sets = box.values
        .where((s) => s.exerciseId == widget.exercise.id)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(widget.exercise.name)),
      body: Column(
        children: [
          TextField(controller: weightController, decoration: const InputDecoration(labelText: "Weight")),
          TextField(controller: repsController, decoration: const InputDecoration(labelText: "Reps")),
          ElevatedButton(onPressed: addSet, child: const Text("Add Set")),

          Expanded(
            child: ListView(
              children: sets.map((s) {
                return ListTile(
                  title: Text("${s.weight} kg x ${s.reps}"),
                );
              }).toList(),
            ),
          )
        ],
      ),
    );
  }
}
