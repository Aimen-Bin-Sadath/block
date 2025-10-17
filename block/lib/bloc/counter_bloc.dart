import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterInitial(result: 0)) {
    // increment handler
    on<Increment>((event, emit) {
      emit(IncrementState(result: state.result + 1));
    });

    // decrement handler
    on<Decrement>((event, emit) {
      emit(DecrementState(result: state.result - 1));
    });
  }
}
