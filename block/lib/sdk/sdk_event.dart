abstract class StudentEvent {}

class FetchStudents extends StudentEvent {}

class EditStudent extends StudentEvent {
  final String id;
  final Map<String, dynamic> updatedData;
  EditStudent(this.id, this.updatedData);
}

class DeleteStudent extends StudentEvent {
  final String id;
  DeleteStudent(this.id);
}

class AddStudent extends StudentEvent {
  final Map<String, dynamic> newStudent;
  AddStudent(this.newStudent);
}

