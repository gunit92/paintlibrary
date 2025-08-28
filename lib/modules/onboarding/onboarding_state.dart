// lib/bloc/onboarding_state.dart
import 'package:equatable/equatable.dart';

class OnboardingState extends Equatable {
  final int currentPageIndex;
  final bool isLastPage;
  final bool isCompleted;

  const OnboardingState({
    required this.currentPageIndex,
    required this.isLastPage,
    required this.isCompleted,
  });

  // Initial state when onboarding starts
  factory OnboardingState.initial() {
    return const OnboardingState(
      currentPageIndex: 0,
      isLastPage: false,
      isCompleted: false,
    );
  }

  // Method to create a new state with updated values
  OnboardingState copyWith({
    int? currentPageIndex,
    bool? isLastPage,
    bool? isCompleted,
  }) {
    return OnboardingState(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      isLastPage: isLastPage ?? this.isLastPage,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  List<Object> get props => [currentPageIndex, isLastPage, isCompleted];
}