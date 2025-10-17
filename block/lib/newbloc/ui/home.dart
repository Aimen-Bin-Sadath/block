

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:block/newbloc/bloc/bloc.dart';
import 'package:block/newbloc/bloc/state.dart';
import 'package:block/newbloc/bloc/student_event.dart';
import 'package:block/newbloc/ui/formpage.dart';


class HomePage extends StatelessWidget {
  final searchCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student List")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchCtrl,
              decoration: InputDecoration(
                labelText: "Search by name",
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () {
                    context.read<StudentBloc>().add(LoadStudentss(searchCtrl.text));
                  },
                ),
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<StudentBloc, StudentState>(
              builder: (context, state) {
                if (state is StudentLoading) {
                  return Center(child: CircularProgressIndicator());
                } else if (state is StudentLoaded) {
                  return ListView.builder(
                    itemCount: state.students.length,
                    itemBuilder: (context, index) {
                      final student = state.students[index];
                      return ListTile(
                        title: Text(student['name']),
                        subtitle: Text("Age: ${student['age']}"),
                      );
                    },
                  );
                } else if (state is StudentError) {
                  return Center(child: Text(state.error));
                }
                return Container();
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
Navigator.push(context, MaterialPageRoute(builder: (context)=>FormPage()));


          // Navigator.push(
          //   context,
          //   MaterialPageRoute(builder: (_) => FormPage()),
          // );
        },
      ),
    );
  }
}