import 'dart:async';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final timerProvider =
StateNotifierProvider.autoDispose<TimerNotifier, TimerState>((ref) {
  final notifier = TimerNotifier();
  ref.onDispose(() => notifier.dispose()); // Ensure cleanup when provider is disposed
  return notifier;
});

class TimerState {
  final bool isRunning;
  final int remainingTime;
  final bool isExpired;
  final bool isInitialized;

  TimerState({
    this.isRunning = false,
    this.remainingTime = 0,
    this.isExpired = false,
    this.isInitialized = false,
  });

  TimerState copyWith({
    bool? isRunning,
    int? remainingTime,
    bool? isExpired,
    bool? isInitialized,
  }) {
    return TimerState(
      isRunning: isRunning ?? this.isRunning,
      remainingTime: remainingTime ?? this.remainingTime,
      isExpired: isExpired ?? this.isExpired,
      isInitialized: isInitialized ?? this.isInitialized,
    );
  }
}

class TimerNotifier extends StateNotifier<TimerState> {
  Timer? _timer;

  TimerNotifier()
      : super(TimerState(
    isRunning: false,
    remainingTime: 120,
    isExpired: false,
  ));

  void startTimer(int duration) {
    if (state.isInitialized || state.isRunning) return; // Prevent restarting

    state = state.copyWith(
      isRunning: true,
      remainingTime: duration,
      isInitialized: true,
      isExpired: false,
    );

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.remainingTime > 0) {
        state = state.copyWith(remainingTime: state.remainingTime - 1);
      } else {
        stopTimer();
        state = state.copyWith(isExpired: true);
      }
    });
  }

  void resetTimer() {
    stopTimer(); // Ensure the previous timer is stopped before restarting
    startTimer(120); // Restart timer for 2 minutes
  }

  void stopTimer() {
    _timer?.cancel();
    _timer = null; // Prevent memory leaks
    state = TimerState(isRunning: false, remainingTime: 0);
  }

  @override
  void dispose() {
    _timer?.cancel(); // Ensure timer is stopped
    _timer = null; // Remove reference to prevent leaks
    super.dispose();
  }
}
