import 'package:block/newbloc/bloc/student_event.dart';
import 'package:block/newbloc/bloc/repository.dart';
import 'package:block/newbloc/bloc/state.dart';

import 'package:flutter_bloc/flutter_bloc.dart';


class StudentBloc extends Bloc<StudentEvent, StudentState> {
  final StudentRepository repo;

  StudentBloc(this.repo) : super(StudentInitial()) {
    on<LoadStudentss>((event, emit) async {
      emit(StudentLoading());
      try {
        final students = await repo.fetchStudents(event.msg);
        emit(StudentLoaded(students, event.msg));
      } catch (_) {
        emit(StudentError("Failed to load"));
      }
    });

    on<AddStudent>((event, emit) async {
      final msg = await repo.addStudent(event.name, event.age, event.password);
      add(LoadStudentss(msg));
    });
  }
}
