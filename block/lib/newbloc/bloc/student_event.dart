abstract class StudentEvent {}

class LoadStudentss extends StudentEvent {
  final String msg;
  LoadStudentss(this.msg);
}

class AddStudent extends StudentEvent {
  final String name;
  final String age;
  final String password;
  AddStudent(this.name, this.age, this.password);
}
