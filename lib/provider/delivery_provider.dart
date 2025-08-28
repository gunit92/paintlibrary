import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/delivery_more_details_model.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/repositories/delivery_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/delivery_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final deliveryProvider = Provider<DeliveryRepostitoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return DeliveryRepostitoryImpl(dio);
}); // Create a new instance of your repository

final deliveryStateProvider =
    StateNotifierProvider.autoDispose<FranchiseNotifier, DeliveryState>(
  (ref) => FranchiseNotifier(
      ref.watch(deliveryProvider)), // Initialize with the repository
);

class DeliveryState {
  final bool isLoading;
  final List<FranchiseModel>? franchises;
  final DeliveryMoreDetailsModel? deliveryMoreDetails;
  final String? error;

  DeliveryState({required this.isLoading, this.franchises, this.deliveryMoreDetails, this.error});

  DeliveryState copyWith(
      {bool? isLoading, List<FranchiseModel>? franchises,DeliveryMoreDetailsModel? deliveryMoreDetails ,String? error}) {
    return DeliveryState(
        isLoading: isLoading ?? this.isLoading,
        franchises: franchises ?? this.franchises,
        deliveryMoreDetails: deliveryMoreDetails,
        error: error ?? this.error);
  }
}

class FranchiseNotifier extends StateNotifier<DeliveryState> {
  final DeliveryRepository _DeliveryRepository;

  FranchiseNotifier(this._DeliveryRepository)
      : super(DeliveryState(isLoading: true));

  Future<void> fetchDeliveryBoy(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final franchise = await _DeliveryRepository.fetchDeliveryBoy(context);
        state = state.copyWith(isLoading: false, franchises: franchise);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> updateDeliveryBoy(
      String id,
      String newFirstName,
      String newLastName,
      String newMobileNumber,
      String newAddress,
      String newLocation,
      BuildContext context,
      WidgetRef ref,
      ) async {
    state = state.copyWith(isLoading: false);
    try {
      await _DeliveryRepository.updateDeliveryBoy(
        id,
        newFirstName,
        newLastName,
        newMobileNumber,
        newAddress,
        newLocation,
        context,
        ref,
      );
      final deliveryBoys = await _DeliveryRepository.fetchDeliveryBoy(context);
      state = state.copyWith(isLoading: false, franchises: deliveryBoys);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> toggleDelivery(
      BuildContext context, String id, int status) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final toggledFranchise =
            _DeliveryRepository.toggleDelivery(context, id, status);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> searchDeliveryBoy(BuildContext context, String name) async {
    state = state.copyWith(isLoading: true);
    try {
      final deliveryBoys =
          await _DeliveryRepository.searchDeliveryBoy(context, name);
      state = state.copyWith(isLoading: false, franchises: deliveryBoys);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchDeliveryMoreDetails(BuildContext context,String id) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final moreDetail = await _DeliveryRepository.fetchDeliveryMoreDetails(context,id);
        state = state.copyWith(isLoading: false, deliveryMoreDetails: moreDetail);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addDeliveryMoreDetails(
      FormData product,
      BuildContext context,
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      final productId = await _DeliveryRepository.addDeliveryMoreDetails(context, product);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
