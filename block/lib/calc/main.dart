import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'calc_bloc.dart';
import 'calc_page.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => CalcBloc(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:CalcPage(),
    );
  }
}
