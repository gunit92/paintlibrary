// lib/bloc/onboarding_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'onboarding_event.dart';
import 'onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  static const int totalPages = 3; // Number of onboarding pages

  OnboardingBloc() : super(OnboardingState.initial()) {
    // Register event handlers
    on<NextPageEvent>(_onNextPage);
    on<PreviousPageEvent>(_onPreviousPage);
    on<SkipOnboardingEvent>(_onSkipOnboarding);
    on<CompleteOnboardingEvent>(_onCompleteOnboarding);
    on<GoToPageEvent>(_onGoToPage);
  }

  // Handle next page navigation
  void _onNextPage(NextPageEvent event, Emitter<OnboardingState> emit) {
    if (state.currentPageIndex < totalPages - 1) {
      final newIndex = state.currentPageIndex + 1;
      emit(state.copyWith(
        currentPageIndex: newIndex,
        isLastPage: newIndex == totalPages - 1,
      ));
    }
  }

  // Handle previous page navigation
  void _onPreviousPage(PreviousPageEvent event, Emitter<OnboardingState> emit) {
    if (state.currentPageIndex > 0) {
      final newIndex = state.currentPageIndex - 1;
      emit(state.copyWith(
        currentPageIndex: newIndex,
        isLastPage: false,
      ));
    }
  }

  // Handle skip onboarding
  void _onSkipOnboarding(SkipOnboardingEvent event, Emitter<OnboardingState> emit) {
    emit(state.copyWith(isCompleted: true));
  }

  // Handle onboarding completion
  void _onCompleteOnboarding(CompleteOnboardingEvent event, Emitter<OnboardingState> emit) {
    emit(state.copyWith(isCompleted: true));
  }

  // Handle direct navigation to specific page
  void _onGoToPage(GoToPageEvent event, Emitter<OnboardingState> emit) {
    if (event.pageIndex >= 0 && event.pageIndex < totalPages) {
      emit(state.copyWith(
        currentPageIndex: event.pageIndex,
        isLastPage: event.pageIndex == totalPages - 1,
      ));
    }
  }
}