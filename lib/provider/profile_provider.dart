import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/repositories/profile_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/profile_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final profileProvider = Provider<ProfileRepostitoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return ProfileRepostitoryImpl(dio);
});

final profileStateProvider =
StateNotifierProvider<FranchiseNotifier, ProfileState>(
      (ref) => FranchiseNotifier(
      ref.watch(profileProvider)),
);

class ProfileState{
  final bool isLoading;
  final FranchiseModel? franchises;
  final String? error;

  ProfileState({required this.isLoading, this.franchises, this.error});

  ProfileState copyWith(
      {bool? isLoading, FranchiseModel? franchises, String? error}) {
    return ProfileState(
        isLoading: isLoading ?? this.isLoading,
        franchises: franchises ?? this.franchises,
        error: error ?? this.error
    );
  }
}

class FranchiseNotifier extends StateNotifier<ProfileState>{
  final ProfileRepository _ProfileRepository;

  FranchiseNotifier(this._ProfileRepository) : super(ProfileState(isLoading: true));

  Future<void>fetchFranchiseProfile(BuildContext context,WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try{
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final franchise = await _ProfileRepository.fetchFranchiseProfile(context,ref);
        state = state.copyWith(isLoading: false, franchises: franchise);}
      );
    }catch(e){
      state = state.copyWith(isLoading:false,error: e.toString());
    }
  }

  Future<void>fetchCustomerProfile(BuildContext context,WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try{
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final franchise = await _ProfileRepository.fetchCustomerProfile(context,ref);
        print("this is provider in profile"+franchise.toString());
        state = state.copyWith(isLoading: false, franchises: franchise);}
      );
    }catch(e){
      state = state.copyWith(isLoading:false,error: e.toString());
    }
  }

  Future<void>fetchDeliveryProfile(BuildContext context,WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try{
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final franchise = await _ProfileRepository.fetchDeliveryProfile(context,ref);
        state = state.copyWith(isLoading: false, franchises: franchise);}
      );
    }catch(e){
      state = state.copyWith(isLoading:false,error: e.toString());
    }
  }

  Future<void> updateCustomer({
    required String fName,
    required String lName,
    required String address,
    required String location,
    required String mobNo,
    required BuildContext context,
    required WidgetRef ref,
  }) async {
    state = state.copyWith(isLoading: true);
    try {
      await _ProfileRepository.updateCustomer(
        firstName: fName,
        lastName: lName,
        address: address,
        location: location,
        mobNo: mobNo,
        context: context,
        ref: ref,
      );
      Future.delayed(Duration(seconds: 1)).then((value){
        fetchCustomerProfile(context,ref);
      });
      // await fetchCustomerProfile(context,ref);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}