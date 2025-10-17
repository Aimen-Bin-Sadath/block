part of 'counter_bloc.dart';

@immutable
sealed class CounterState {
  final int result;
  const CounterState({required this.result});
}

final class CounterInitial extends CounterState {
  const CounterInitial({int result = 0}) : super(result: result);
}

final class IncrementState extends CounterState {
  const IncrementState({required int result}) : super(result: result);
}

final class DecrementState extends CounterState {
  const DecrementState({required int result}) : super(result: result);
}
