abstract class StudentState {}

class StudentInitial extends StudentState {}
class StudentLoading extends StudentState {}
class StudentLoaded extends StudentState {
  final List students;
  final String msg;
  StudentLoaded(this.students, this.msg);
}
class StudentError extends StudentState {
  final String error;
  StudentError(this.error);
}
