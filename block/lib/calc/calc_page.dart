import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'calc_bloc.dart';


class CalcPage extends StatefulWidget {
  const CalcPage({super.key});

  @override
  State<CalcPage> createState() => _CalcPageState();
}

class _CalcPageState extends State<CalcPage> {
  final num1 = TextEditingController();
  final num2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Text("Simple Calculator",style: GoogleFonts.nunito(fontSize: 25,fontWeight: FontWeight.bold),)),
      body: Padding(
        padding:  EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: num1,
              decoration:InputDecoration(labelText: "Number 1"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: num2,
              decoration:InputDecoration(labelText: "Number 2"),
              keyboardType: TextInputType.number,
            ),
             SizedBox(height: 20),
            BlocBuilder<CalcBloc, CalcState>(
              builder: (context, state) {
                return Text(
                  state.result,
                  style: GoogleFonts.nunito(fontSize: 25,fontWeight: FontWeight.bold),
                );
              },
            ),
             SizedBox(height: 20),
            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () {
                    final a = double.tryParse(num1.text) ?? 0;
                    final b = double.tryParse(num2.text) ?? 0;
                    context.read<CalcBloc>().add(AddNumbers(a, b));
                  },
                  child:  Text("+"),
                ),
                ElevatedButton(
                  onPressed: () {
                    final a = double.tryParse(num1.text) ?? 0;
                    final b = double.tryParse(num2.text) ?? 0;
                    context.read<CalcBloc>().add(SubtractNumbers(a, b));
                  },
                  child:  Text("-"),
                ),
                ElevatedButton(
                  onPressed: () {
                    final a = double.tryParse(num1.text) ?? 0;
                    final b = double.tryParse(num2.text) ?? 0;
                    context.read<CalcBloc>().add(MultiplyNumbers(a, b));
                  },
                  child:  Text("×"),
                ),
                ElevatedButton(
                  onPressed: () {
                    final a = double.tryParse(num1.text) ?? 0;
                    final b = double.tryParse(num2.text) ?? 0;
                    context.read<CalcBloc>().add(DivideNumbers(a, b));
                  },
                  child:  Text("÷"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
