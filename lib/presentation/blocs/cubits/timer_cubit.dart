import 'dart:async';
import 'package:carcentric/presentation/blocs/states/timer_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TimerCubit extends Cubit<TimerState> {
  TimerCubit({required int initialSeconds})
    : _initialSeconds = initialSeconds,
      super(TimerState.initial(initialSeconds)) {
    start();
  }

  final int _initialSeconds;
  Timer? _timer;

  void start() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (state.secondsLeft <= 1) {
        _timer?.cancel();
        emit(state.copyWith(secondsLeft: 0, canSendAgain: true));
      } else {
        emit(state.copyWith(secondsLeft: state.secondsLeft - 1));
      }
    });
  }

  void reset() {
    emit(TimerState.initial(_initialSeconds));
    start();
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
