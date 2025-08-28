import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/repositories/franchise_customer_repository_impl.dart';
import 'package:paint_lib/core/data/repositories/franchise_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/franchise_customer_repository.dart';
import 'package:paint_lib/core/domain/repositories/franchise_repository.dart';

import '../core/data/repositories/delivery_repository_impl.dart';
import '../core/domain/repositories/delivery_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final franchiseCustomerProvider = Provider<FranchiseCustomerRepositoryImpl>((ref) {
  // log("-------------> MY LOG $franchiseCustomerProvider ");
  final dio = ref.watch(dioProvider);
  return FranchiseCustomerRepositoryImpl(dio);
}); // Create a new instance of your repository

final franchiseCustomerStateProvider =
StateNotifierProvider<FranchiseNotifier, FranchiseCustomerState>(
      (ref) => FranchiseNotifier(
      ref.watch(franchiseCustomerProvider)), // Initialize with the repository
);

class FranchiseCustomerState{
  final bool isLoading;
  final List<FranchiseModel>? franchises;
  final String? error;

  FranchiseCustomerState({required this.isLoading, this.franchises, this.error});

  FranchiseCustomerState copyWith(
      {bool? isLoading, List<FranchiseModel>? franchises, String? error}) {
    return FranchiseCustomerState(
        isLoading: isLoading ?? this.isLoading,
        franchises: franchises ?? this.franchises,
        error: error ?? this.error
    );
  }
}

class FranchiseNotifier extends StateNotifier<FranchiseCustomerState>{
  final FranchiseCustomerRepository _FranchiseCustomerRepository;

  FranchiseNotifier(this._FranchiseCustomerRepository) : super(FranchiseCustomerState(isLoading: true));

  Future<void>fetchFranchiseCustomer(BuildContext context,WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try{
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final franchise = await _FranchiseCustomerRepository.fetchFranchiseCustomer(context,ref);
        state = state.copyWith(isLoading: false, franchises: franchise);}
      );
    }catch(e){
      state = state.copyWith(isLoading:false,error: e.toString());
    }
  }

  Future<void> searchCustomer(String name, BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      final franchise =
      await _FranchiseCustomerRepository.searchCustomer(context, name, ref);
      state = state.copyWith(isLoading: false, franchises: franchise);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> toggleCustomer(
      BuildContext context, String id, int status) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final toggledCustomer =
        _FranchiseCustomerRepository.toggleCustomer(context, id, status);
        state = state.copyWith(isLoading: false);

        log("THIS IS RESPONSE --->>>>> $toggledCustomer $id $status");
      });
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }
}