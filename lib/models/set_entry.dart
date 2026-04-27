import 'package:hive/hive.dart';

part 'set_entry.g.dart';

@HiveType(typeId: 0)
class SetEntry extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String exerciseId;

  @HiveField(2)
  final int reps;

  @HiveField(3)
  final double weight;

  SetEntry({
    required this.id,
    required this.exerciseId,
    required this.reps,
    required this.weight,
  });
}