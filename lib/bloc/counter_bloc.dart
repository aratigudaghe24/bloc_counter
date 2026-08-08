import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState(0)) {
    on<Increment>(_increment);
    on<Decrement>(_decrement);
    on<Reset>(_reset);
  }

  void _increment(Increment event, Emitter<CounterState> emit) {
    if (state.counter < 10) {
      emit(CounterState(state.counter + 1));
    }
  }

  void _decrement(Decrement event, Emitter<CounterState> emit) {
    if (state.counter > 0) {
      emit(CounterState(state.counter - 1));
    }
  }

  void _reset(Reset event, Emitter<CounterState> emit) {
    emit(const CounterState(0));
  }
}
