part of 'calc_bloc.dart';

@immutable
sealed class CalcEvent {}

class AddNumbers extends CalcEvent {
  final double a, b;
  AddNumbers(this.a, this.b);
}

class SubtractNumbers extends CalcEvent {
  final double a, b;
  SubtractNumbers(this.a, this.b);
}

class MultiplyNumbers extends CalcEvent {
  final double a, b;
  MultiplyNumbers(this.a, this.b);
}

class DivideNumbers extends CalcEvent {
  final double a, b;
  DivideNumbers(this.a, this.b);
}
