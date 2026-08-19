import 'package:hive/hive.dart';
part 'plan.g.dart';

@HiveType(typeId: 2)
class Plan {
  @HiveField(0)
  late int id;
  @HiveField(1)
  late String lesson;
  @HiveField(2)
  late List<int> time;
  @HiveField(3)
  late int cunterTests;
  @HiveField(4)
  late List<String> markUpTime;
  @HiveField(5)
  late List<int> markUpHour;

  Plan({
    required this.id,
    required this.lesson,
    required this.time,
    required this.cunterTests,
    required this.markUpTime,
    required this.markUpHour,
  });

  @override
  String toString() =>
      "(id: $id, lesson: '$lesson', time $time, cunterTests: $cunterTests, markUpTime: $markUpTime, markUpHour: $markUpHour)";
}
