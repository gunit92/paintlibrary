import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/feedback_model.dart';
import 'package:paint_lib/core/data/repositories/feedback_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/feedback_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final feedbackProvider = Provider<FeedbackRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return FeedbackRepositoryImpl(dio);
}); // Create a new instance of your repository

final feedbackStateProvider =
StateNotifierProvider<FeedbackNotifier, FeedbackState>(
      (ref) => FeedbackNotifier(
      ref.watch(feedbackProvider)), // Initialize with the repository
);

class FeedbackState {
  final bool isLoading;
  final List<FeedbackModel>? feedbacks;
  final String? error;

  FeedbackState({required this.isLoading, this.feedbacks, this.error});

  FeedbackState copyWith(
      {bool? isLoading, List<FeedbackModel>? feedbacks, String? error}) {
    return FeedbackState(
        isLoading: isLoading ?? this.isLoading,
        feedbacks: feedbacks ?? this.feedbacks,
        error: error ?? this.error);
  }
}

class FeedbackNotifier extends StateNotifier<FeedbackState> {
  final FeedbackRepository _feedbackRepository;

  FeedbackNotifier(this._feedbackRepository)
      : super(FeedbackState(isLoading: true));

  Future<void> fetchFeedback(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final feedback = await _feedbackRepository.fetchFeedback(context);
        state = state.copyWith(isLoading: false, feedbacks: feedback);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addFranchiseFeedback(
      BuildContext context,
      WidgetRef ref,
      String feedbackDescription
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _feedbackRepository.addFranchiseFeedback(context,ref,feedbackDescription);
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final feedback = await _feedbackRepository.fetchFeedback(context);
        state = state.copyWith(isLoading: false, feedbacks: feedback);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addDeliveryFeedback(
      BuildContext context,
      WidgetRef ref,
      String feedbackDescription
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _feedbackRepository.addDeliveryFeedback(context,ref,feedbackDescription);
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final feedback = await _feedbackRepository.fetchFeedback(context);
        state = state.copyWith(isLoading: false, feedbacks: feedback);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addCustomerFeedback(
      BuildContext context,
      WidgetRef ref,
      String feedbackDescription
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _feedbackRepository.addCustomerFeedback(context,ref,feedbackDescription);
      // WidgetsBinding.instance.addPostFrameCallback((_) async {
      //   final feedback = await _feedbackRepository.fetchFeedback(context);
      //   state = state.copyWith(isLoading: false, feedbacks: feedback);
      // });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
