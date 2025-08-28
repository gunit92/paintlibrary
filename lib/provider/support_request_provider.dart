import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/support_request_model.dart';
import 'package:paint_lib/core/data/repositories/support_request_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/support_request_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final supportRequestProvider = Provider<SupportRequestRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return SupportRequestRepositoryImpl(dio);
}); // Create a new instance of your repository

final supportRequestStateProvider =
StateNotifierProvider<SupportRequestNotifier, SupportRequestState>(
      (ref) => SupportRequestNotifier(
      ref.watch(supportRequestProvider)), // Initialize with the repository
);

class SupportRequestState {
  final bool isLoading;
  final List<SupportRequestModel>? supportRequests;
  final String? error;

  SupportRequestState({required this.isLoading, this.supportRequests, this.error});

  SupportRequestState copyWith(
      {bool? isLoading, List<SupportRequestModel>? supportRequests, String? error}) {
    return SupportRequestState(
        isLoading: isLoading ?? this.isLoading,
        supportRequests: supportRequests ?? this.supportRequests,
        error: error ?? this.error);
  }
}

class SupportRequestNotifier extends StateNotifier<SupportRequestState> {
  final SupportRequestRepository _supportRequestRepository;

  SupportRequestNotifier(this._supportRequestRepository)
      : super(SupportRequestState(isLoading: true));

  Future<void> fetchSupportRequest(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final supportRequest = await _supportRequestRepository.fetchSupportRequest(context);
        state = state.copyWith(isLoading: false, supportRequests: supportRequest);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addSupportRequest(
      BuildContext context,
      WidgetRef ref,
      String name,
      String userType,
      String email,
      String mobilenumber,
      String feedbackdescription
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _supportRequestRepository.addSupportRequest(context,ref,name,userType,email,mobilenumber,feedbackdescription);
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final supportRequest = await _supportRequestRepository.fetchSupportRequest(context);
        state = state.copyWith(isLoading: false, supportRequests: supportRequest);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
