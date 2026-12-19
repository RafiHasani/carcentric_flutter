import 'package:equatable/equatable.dart';

class TimerState extends Equatable {
  final int secondsLeft;
  final bool canSendAgain;

  const TimerState({required this.secondsLeft, required this.canSendAgain});

  factory TimerState.initial(int seconds) {
    return TimerState(secondsLeft: seconds, canSendAgain: false);
  }

  TimerState copyWith({int? secondsLeft, bool? canSendAgain}) {
    return TimerState(
      secondsLeft: secondsLeft ?? this.secondsLeft,
      canSendAgain: canSendAgain ?? this.canSendAgain,
    );
  }

  @override
  List<Object> get props => [secondsLeft, canSendAgain];
}
