import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'dart:math';

part 'quote_event.dart';
part 'quote_state.dart';

class QuoteBloc extends Bloc<QuoteEvent, QuoteState> {
  final List<String> _quotes = [
    "Stay sigma, stay grinding 🗿",
    "Skibidi toilet taught me discipline 🚽🔥",
    "Code, Eat, Sleep, Repeat 💻",
    "Your vibe attracts your tribe ✨",
    "Ohio is temporary, rizz is eternal 😎",
  ];

  final _random = Random();

  QuoteBloc() : super(const QuoteState("Press the button for wisdom")) {
    on<GetRandomQuote>((event, emit) {
      final randomQuote = _quotes[_random.nextInt(_quotes.length)];
      emit(QuoteState(randomQuote));
    });
  }
}
