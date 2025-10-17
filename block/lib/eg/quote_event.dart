part of 'quote_bloc.dart';

@immutable
sealed class QuoteEvent {}

class GetRandomQuote extends QuoteEvent {}
