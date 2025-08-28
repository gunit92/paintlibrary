import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/user_model.dart';
import 'package:paint_lib/core/data/repositories/user_repository_impl.dart';

import '../../core/dio_client.dart';
import '../../core/domain/repositories/user_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final adminLoginProvider = Provider<UserRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return UserRepositoryImpl(dio);
}); // Create a new instance of your repository

final loginStateProvider = StateNotifierProvider<LoginNotifier, UserState>(
  (ref) => LoginNotifier(
      ref.watch(adminLoginProvider)), // Initialize with the repository
);

class UserState {
  final bool isLoading;
  final UserModel? user;
  final String? error;

  UserState({required this.isLoading, this.user, this.error});

  UserState copyWith({bool? isLoading, UserModel? user, String? error}) {
    return UserState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      user: user,
    );
  }
}

class LoginNotifier extends StateNotifier<UserState> {
  final UserRepository _UserRepository;

  LoginNotifier(this._UserRepository)
      : super(UserState(
          isLoading: true,
        ));

  Future<void> adminLogin(
      String email, String otp, BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);

    try {
      print(email);
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final user = await _UserRepository.adminLogin(email, otp, context, ref);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> franchiseLogin(
      String email, String otp, BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);

    try {
      print(email);
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final user =
            await _UserRepository.franchiseLogin(email, otp, context, ref);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> deliveryLogin(
      String email, String otp, BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);

    try {
      print(email);
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final user =
            await _UserRepository.deliveryLogin(email, otp, context, ref);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> customerLogin(
      String email, String otp, BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);

    try {
      print(email);
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final user =
            await _UserRepository.customerLogin(email, otp, context, ref);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> verifyOTP(String email, String otp, String type,
      BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);

    try {
      print(email);
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final user =
            await _UserRepository.verifyOTP(email, otp, type, context, ref);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> franchiseCompleteProfile(String id, UserModel userModel,
      String type, BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final user = await _UserRepository.franchiseCompleteProfile(
            id, userModel, type, context, ref);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> deliveryCompleteProfile(String id, UserModel userModel,
      String type, BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final user = await _UserRepository.deliveryCompleteProfile(
            id, userModel, type, context, ref);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> customerCompleteProfile(String id, UserModel userModel,
      String type, BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final user = await _UserRepository.customerCompleteProfile(
            id, userModel, type, context, ref);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> uploadFranchiseAadharCard(
    String id,
    PlatformFile file,
    BuildContext context,
    WidgetRef ref,
  ) async {
    state = state.copyWith(isLoading: true);
    try {
      final user = await _UserRepository.uploadFranchiseAadharCard(
          id, file, context, ref);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> uploadCustomerAadharCard(
    String id,
    PlatformFile file,
    BuildContext context,
    WidgetRef ref,
  ) async {
    state = state.copyWith(isLoading: true);
    try {
      final user = await _UserRepository.uploadCustomerAadharCard(
          id, file, context, ref);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> uploadDeliveryAadharCard(
    String id,
    PlatformFile file,
    BuildContext context,
    WidgetRef ref,
  ) async {
    state = state.copyWith(isLoading: true);
    try {
      final user = await _UserRepository.uploadDeliveryAadharCard(
          id, file, context, ref);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
