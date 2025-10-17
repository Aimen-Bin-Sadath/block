import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'calc_event.dart';
part 'calc_state.dart';

class CalcBloc extends Bloc<CalcEvent, CalcState> {
  CalcBloc() : super(CalcState("Result here")) {
    on<AddNumbers>((event, emit) {
      emit(CalcState((event.a + event.b).toString()));
    });

    on<SubtractNumbers>((event, emit) {
      emit(CalcState((event.a - event.b).toString()));
    });

    on<MultiplyNumbers>((event, emit) {
      emit(CalcState((event.a * event.b).toString()));
    });

    on<DivideNumbers>((event, emit) {
      if (event.b == 0) {
        emit(CalcState("Error: /0"));
      } else {
        emit(CalcState((event.a / event.b).toString()));
      }
    });
  }
}
