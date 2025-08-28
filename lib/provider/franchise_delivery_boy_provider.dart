import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/repositories/franchise_customer_repository_impl.dart';
import 'package:paint_lib/core/data/repositories/franchise_delivery_boy_repository_impl.dart';
import 'package:paint_lib/core/data/repositories/franchise_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/franchise_customer_repository.dart';
import 'package:paint_lib/core/domain/repositories/franchise_delivery_boy_repository.dart';
import 'package:paint_lib/core/domain/repositories/franchise_repository.dart';

import '../core/data/repositories/delivery_repository_impl.dart';
import '../core/domain/repositories/delivery_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final franchiseDeliveryBoyProvider = Provider<FranchiseDeliveryBoyRepositoryImpl>((ref) {
  // log("-------------> MY LOG $franchiseDeliveryBoyProvider ");
  final dio = ref.watch(dioProvider);
  return FranchiseDeliveryBoyRepositoryImpl(dio);
}); // Create a new instance of your repository

final franchiseDeliveryBoyStateProvider =
StateNotifierProvider<FranchiseNotifier, FranchiseDeliveryBoyState>(
      (ref) => FranchiseNotifier(
      ref.watch(franchiseDeliveryBoyProvider)), // Initialize with the repository
);

class FranchiseDeliveryBoyState{
  final bool isLoading;
  final List<FranchiseModel>? franchises;
  final String? error;

  FranchiseDeliveryBoyState({required this.isLoading, this.franchises, this.error});

  FranchiseDeliveryBoyState copyWith(
      {bool? isLoading, List<FranchiseModel>? franchises, String? error}) {
    return FranchiseDeliveryBoyState(
        isLoading: isLoading ?? this.isLoading,
        franchises: franchises ?? this.franchises,
        error: error ?? this.error
    );
  }
}

class FranchiseNotifier extends StateNotifier<FranchiseDeliveryBoyState>{
  final FranchiseDeliveryBoyRepository _FranchiseDeliveryBoyRepository;

  FranchiseNotifier(this._FranchiseDeliveryBoyRepository) : super(FranchiseDeliveryBoyState(isLoading: true));

  Future<void>fetchFranchiseDeliveryBoy(BuildContext context,WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try{
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final franchise = await _FranchiseDeliveryBoyRepository.fetchFranchiseDeliveryBoy(context,ref);
        state = state.copyWith(isLoading: false, franchises: franchise);}
      );
    }catch(e){
      state = state.copyWith(isLoading:false,error: e.toString());
    }
  }

  Future<void>fetchDeliveryBoyByFranchise(BuildContext context,WidgetRef ref,String id) async {
    // state = state.copyWith(isLoading: true);
    try{
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final franchise = await _FranchiseDeliveryBoyRepository.fetchDeliveryBoyByFranchise(context,ref,id);
        state = state.copyWith(isLoading: false, franchises: franchise);}
      );
    }catch(e){
      state = state.copyWith(isLoading:false,error: e.toString());
    }
  }
  Future<void> searchDeliveryBoy(String name, BuildContext context,WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      final franchise =
      await _FranchiseDeliveryBoyRepository.searchDeliveryBoy(context, name, ref);
      state = state.copyWith(isLoading: false, franchises: franchise);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> toggleDeliveryBoy(
      BuildContext context, String id, int status) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final toggledDeliveryBoy =
        _FranchiseDeliveryBoyRepository.toggleDeliveryBoy(context, id, status);
        state = state.copyWith(isLoading: false);

        log("THIS IS RESPONSE --->>>>> $toggledDeliveryBoy $id $status");
      });
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void>scanQrCode(
      BuildContext context,
      WidgetRef ref,
      String orderId,
      String deliveryBoyId,
      String paintingId,
      String qrCode
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      final franchise = await _FranchiseDeliveryBoyRepository.scanQrCode(context,ref,orderId,deliveryBoyId,paintingId,qrCode);
      state = state.copyWith(isLoading: false);
      return franchise;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void>postOtpVerify(BuildContext context,WidgetRef ref,String id,String otp) async {
    // state = state.copyWith(isLoading: true);
    try{
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final franchise = await _FranchiseDeliveryBoyRepository.postOtpVerify(context,ref,id,otp);
        state = state.copyWith(isLoading: false);
      }
      );
    }catch(e){
      state = state.copyWith(isLoading:false,error: e.toString());
    }
  }
}