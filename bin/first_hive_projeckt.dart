import 'package:first_hive_projeckt/models/studentModel.dart';
import 'package:hive/hive.dart';

String studentsBox = "studentBox";
String counterIdBox = "counterIdBox";

void main(List<String> arguments) async {
  Hive.init("data");
  Hive.registerAdapter(StudentAdapter());

  Student s = Student(
    name: "dani",
    falimy: "dalghakpour",
    age: "28",
    city: "esfahan",
    lessons: ["فیزیک", "علوم", "ریاضی"],
  );

  await saveData(s);
  // await clearData();
  // print(Student.id);
  var id = await Student.loadId().then((value) => value);
  await loadData().then((value) => print("${value} ${id}"));
}

Future<void> saveData(Student s) async {
  var testBox = await Hive.openBox(studentsBox);
  await testBox.add(s);
  await Student.incrementId();
  await testBox.close();

  print("Data Saved Successfully!");
}

Future<List<Student>> loadData() async {
  var testBox = await Hive.openBox(studentsBox);
  var counterId = await Hive.openBox(counterIdBox);

  int counterInstance = await counterId.get("id") ?? 0;

  List<Student> studentsList = [];

  for (var i = 0; i < counterInstance; i++) {
    studentsList.add(await testBox.getAt(i));
  }

  await testBox.close();
  await counterId.close();

  print("Data loaded Successfully!");

  return studentsList;
}

Future<void> clearData() async {
  var testBox = await Hive.openBox(studentsBox);
  var counterId = await Hive.openBox(counterIdBox);

  // Student.clearId();
  await testBox.clear();
  await testBox.close();

  await counterId.clear();
  await counterId.close();

  print("Data Cleared Successfully!");
}
