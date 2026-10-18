import 'package:bloc/bloc.dart';
import 'package:rxdart/rxdart.dart';

EventTransformer<T> blocDebounce<T>(Duration duration) {
  return (events, mapper) => events.debounceTime(duration).flatMap(mapper);
}
