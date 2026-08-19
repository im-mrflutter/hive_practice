import 'package:first_hive_projeckt/models/plan.dart';
import 'package:first_hive_projeckt/models/studentModel.dart';
import 'package:hive/hive.dart';

String studentsBox = "studentBox";
String counterIdBox = "counterIdBox";
String planBox = "planBox";

void main(List<String> arguments) async {
  Hive.init("data");
  Hive.registerAdapter(StudentAdapter());
  Hive.registerAdapter(PlanAdapter());
  // model 1
  // Student s = Student(
  //   name: "dani",
  //   falimy: "dalghakpour",
  //   age: "28",
  //   city: "esfahan",
  //   lessons: ["فیزیک", "علوم", "ریاضی"],
  // );
  // await saveData(s);
  // // await clearData();
  // var id = await Student.loadId().then((value) => value);
  // await loadData().then((value) => print("${value} ${id}"));
  // // model1

  // model2
  List<Plan> plans = [
    Plan(
      id: 1,
      lesson: "lesson1",
      time: [10, 10],
      cunterTests: 10,
      markUpTime: ["this is test", "this is testttt"],
      markUpHour: [1, 2, 3, 4],
    ),
    Plan(
      id: 2,
      lesson: "lesson2",
      time: [10, 10],
      cunterTests: 10,
      markUpTime: ["this is test2", "this is testttt2"],
      markUpHour: [1, 2, 3, 4],
    ),
    Plan(
      id: 3,
      lesson: "lesson3",
      time: [10, 10],
      cunterTests: 10,
      markUpTime: ["this is test3", "this is testttt3"],
      markUpHour: [1, 2, 3, 4],
    ),
    Plan(
      id: 4,
      lesson: "lesson4",
      time: [10, 10],
      cunterTests: 10,
      markUpTime: ["this is test4", "this is testttt4"],
      markUpHour: [1, 2, 3, 4],
    ),
    Plan(
      id: 5,
      lesson: "lesson5",
      time: [10, 10],
      cunterTests: 10,
      markUpTime: ["this is test5", "this is testttt5"],
      markUpHour: [1, 2, 3, 4],
    ),
  ];

  await savePlan(plans);
  await loadPlans().then((value) => print(value));

  // await clearPlanData();
}

//model 1 - each instance of student has a unique id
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
//model1

// model2 - all instances of plans are saved as a list of Plan objects

Future<void> savePlan(List<Plan> planList) async {
  var planbox = await Hive.openBox(planBox);
  await planbox.put("planList", planList);
  await planbox.close();

  print("palns saved Successfully!");
}

Future<List<Plan>> loadPlans() async {
  var planbox = await Hive.openBox(planBox);
  var allDatas = await planbox.get("planList");
  List<Plan> plansList = [];

  for (var e in allDatas) {
    plansList.add(e);
  }

  await planbox.close();
  print("palns loaded Successfully!");

  return plansList;
}

Future<void> clearPlanData() async {
  var planbox = await Hive.openBox(planBox);

  await planbox.clear();
  await planbox.close();

  print("palns cleared Successfully!");
}

// model2
