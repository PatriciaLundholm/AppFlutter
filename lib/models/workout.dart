import 'package:hive/hive.dart';

part 'workout.g.dart';

@HiveType(typeId: 1)
class Workout extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final DateTime date;

  @HiveField(3)
  final String bodyPart;

  @HiveField(4)
  final List<String> exerciseIds;

  Workout({
    required this.id,
    required this.name,
    required this.date,
    required this.bodyPart,
    required this.exerciseIds,
  });
}
