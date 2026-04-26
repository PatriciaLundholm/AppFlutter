class Exercise {
  final String name;
  final List<SetEntry> sets;

  Exercise({required this.name, required this.sets});
}

class SetEntry {
  final int reps;
  final double weight;

  SetEntry(this.reps, this.weight);
}
