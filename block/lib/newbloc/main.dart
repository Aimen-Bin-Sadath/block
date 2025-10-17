
import 'package:block/newbloc/bloc/bloc.dart';
import 'package:block/newbloc/bloc/repository.dart';
import 'package:block/newbloc/bloc/student_event.dart';
import 'package:block/newbloc//ui/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final StudentRepository repo = StudentRepository();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (context) => StudentBloc(repo)..add(LoadStudentss("")),
        child: HomePage(),
      ),
    );
  }
}

