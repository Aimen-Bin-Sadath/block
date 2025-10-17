import 'dart:convert';
import 'package:block/sdk/sdk_event.dart';
import 'package:block/sdk/sdk_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class StudentBloc extends Bloc<StudentEvent, StudentState> {
  StudentBloc() : super(StudentInitial()) {
    // Fetch
    on<FetchStudents>((event, emit) async {
      emit(StudentLoading());
      try {
        final url = Uri.parse("http://172.19.176.1:8000/view_user/");
        final response = await http.post(url);
        if (response.statusCode == 200) {
          final jsonData = jsonDecode(response.body);
          final students = List<Map<String, dynamic>>.from(jsonData['data']);
          emit(StudentLoaded(students));
        } else {
          emit(StudentError("Failed to load data"));
        }
      } catch (e) {
        emit(StudentError("Network error"));
      }
    });

    // Edit
    on<EditStudent>((event, emit) async {
      try {
        final url = Uri.parse("http://172.19.176.1:8000/edit_user/");
        final response = await http.post(url, body: {
          "id": event.id,
          ...event.updatedData,
        });
        if (response.statusCode == 200) {
          add(FetchStudents()); // refresh list after edit
        } else {
          emit(StudentError("Failed to edit student"));
        }
      } catch (e) {
        emit(StudentError("Network error while editing"));
      }
    });

      // Delete
      on<DeleteStudent>((event, emit) async {
        try {
          final url = Uri.parse("http://172.19.176.1:8000/delete_user/");
          final response = await http.post(url, body: {"id": event.id});

          if (response.statusCode == 200) {
            add(FetchStudents()); // refresh list after delete
          } else {
            emit(StudentError("Failed to delete student"));
          }
        } catch (e) {
          emit(StudentError("Network error while deleting"));
        }
      });

    // Add Student
    on<AddStudent>((event, emit) async {
      try {
        final url = Uri.parse("http://172.19.176.1:8000/add_user/");
        print(event.newStudent);
        final response = await http.post(url, body: event.newStudent);

        print(response.statusCode);
        if (response.statusCode == 200) {
          add(FetchStudents()); // refresh list after add
        } else {
          emit(StudentError("Failed to add student"));
        }
      } catch (e) {
        emit(StudentError("Network error while adding"));
      }
    });

  }
}
