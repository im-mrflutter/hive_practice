import 'package:hive/hive.dart';
part 'studentModel.g.dart';

String counterIdBox = "counterIdBox";

@HiveType(typeId: 1)
class Student {
  @HiveField(0)
  late String name;
  @HiveField(1)
  late String falimy;
  @HiveField(2)
  late String age;
  @HiveField(3)
  late String city;
  @HiveField(4)
  late List<String> lessons;

  Student({
    required this.name,
    required this.falimy,
    required this.age,
    required this.city,
    required this.lessons,
  });

  static Future<void> incrementId() async {
    var counitBox = await Hive.openBox(counterIdBox);
    int id = await counitBox.get("id") ?? 0;
    //
    id++;
    //
    await counitBox.put("id", id);
    await counitBox.close();
  }

  static void decrementId() async {
    var counitBox = await Hive.openBox(counterIdBox);
    int id = await counitBox.get("id") ?? 1;
    //
    id--;
    //
    await counitBox.put("id", id);
    await counitBox.close();
  }

  // static void clearId() => id = 0;
  static Future<int> loadId() async {
    var counitBox = await Hive.openBox(counterIdBox);
    int id = await counitBox.get("id") ?? 0;
    await counitBox.close();

    return id;
  }

  @override
  String toString() {
    // TODO: implement toString
    return "name: $name, falimy: $falimy, age: $age, city: $city, lessons: $lessons ";
  }
}
