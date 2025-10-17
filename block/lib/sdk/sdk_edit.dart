import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'sdk_bloc.dart';
import 'sdk_event.dart';

class StudentEditPage extends StatefulWidget {
  final Map<String, dynamic> student;
  StudentEditPage({required this.student});

  @override
  _StudentEditPageState createState() => _StudentEditPageState();
}

class _StudentEditPageState extends State<StudentEditPage> {
  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController emailController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.student['name']);
    phoneController = TextEditingController(text: widget.student['phoneno']);
    emailController = TextEditingController(text: widget.student['email']);
  }

  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<StudentBloc>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Edit Student")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: InputDecoration(labelText: "Name")),
            TextField(controller: phoneController, decoration: InputDecoration(labelText: "Phone")),
            TextField(controller: emailController, decoration: InputDecoration(labelText: "Email")),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                bloc.add(
                  EditStudent(
                    widget.student['id'].toString(),
                    {
                      "name": nameController.text,
                      "phone": phoneController.text,
                      "email": emailController.text,
                    },
                  ),
                );
                Navigator.pop(context);
              },
              child: Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
