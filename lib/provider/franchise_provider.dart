import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/more_details_model.dart';
import 'package:paint_lib/core/data/repositories/franchise_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/franchise_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final franchiseProvider = Provider<FranchiseRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return FranchiseRepositoryImpl(dio);
}); // Create a new instance of your repository

final franchiseStateProvider =
    StateNotifierProvider.autoDispose<FranchiseNotifier, FranchiseState>(
  (ref) => FranchiseNotifier(
      ref.watch(franchiseProvider)), // Initialize with the repository
);

class FranchiseState {
  final bool isLoading;
  final List<FranchiseModel>? franchises;
  final MoreDetailsModel? moreDetails;
  final String? error;

  FranchiseState({required this.isLoading, this.franchises, this.moreDetails,this.error});

  FranchiseState copyWith(
      {bool? isLoading, List<FranchiseModel>? franchises,MoreDetailsModel? moreDetails, String? error}) {
    return FranchiseState(
        isLoading: isLoading ?? this.isLoading,
        franchises: franchises ?? this.franchises,
        moreDetails: moreDetails,
        error: error ?? this.error);
  }
}

class FranchiseNotifier extends StateNotifier<FranchiseState> {
  final FranchiseRepository _franchiseRepository;

  FranchiseNotifier(this._franchiseRepository)
      : super(FranchiseState(isLoading: true));

  Future<void> fetchFranchise(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final franchise = await _franchiseRepository.fetchFranchise(context);
        state = state.copyWith(isLoading: false, franchises: franchise);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchActiveFranchise(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final franchise = await _franchiseRepository.fetchActiveFranchise(context);
        state = state.copyWith(isLoading: false, franchises: franchise);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> toggleFranchise(
      BuildContext context, String id, int status) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final toggledFranchise =
            _franchiseRepository.toggleFranchise(context, id, status);
        state = state.copyWith(isLoading: false);

        log("THIS IS RESPONSE --->>>>> $toggledFranchise $id $status");
      });
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> updateFranchise(
    String id,
    String newFirstName,
    String newLastName,
    String newEmail,
    String newMobileNumber,
    String newAddress,
    String newLocation,
    BuildContext context,
    WidgetRef ref,
  ) async {
    state = state.copyWith(isLoading: true);
    try {
      await _franchiseRepository.updateFranchise(
        id,
        newFirstName,
        newLastName,
        newEmail,
        newMobileNumber,
        newAddress,
        newLocation,
        context,
        ref,
      );
      final franchise = await _franchiseRepository.fetchFranchise(context);
      state = state.copyWith(isLoading: false, franchises: franchise);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> searchFranchise(String name, BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      final franchise =
          await _franchiseRepository.searchFranchise(context, name);
      state = state.copyWith(isLoading: false, franchises: franchise);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchFranchiseMoreDetails(BuildContext context,String id) async {
    state = state.copyWith(isLoading: true,moreDetails: null);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final moreDetail = await _franchiseRepository.fetchFranchiseMoreDetails(context,id);
        state = state.copyWith(isLoading: false, moreDetails: moreDetail);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addFranchiseMoreDetails(
      BuildContext context,
      String id,
      MoreDetailsModel moreDetailsModel
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _franchiseRepository.addFranchiseMoreDetails(context,id,moreDetailsModel);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
