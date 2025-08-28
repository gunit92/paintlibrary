// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:paint_lib/core/data/models/franchise_model.dart';
// import 'package:paint_lib/core/data/repositories/delivery_profile_repository_impl.dart';
// import 'package:paint_lib/core/data/repositories/franchise_repository_impl.dart';
// import 'package:paint_lib/core/data/repositories/profile_repository_impl.dart';
// import 'package:paint_lib/core/dio_client.dart';
// import 'package:paint_lib/core/domain/repositories/delivery_profile_repository.dart';
// import 'package:paint_lib/core/domain/repositories/franchise_repository.dart';
// import 'package:paint_lib/core/domain/repositories/profile_repository.dart';
//
// final dioProvider = Provider<DioClient>((ref) => DioClient());
//
// final deliveryProfileProvider = Provider<DeliveryProfileRepostitoryImpl>((ref) {
//   final dio = ref.watch(dioProvider);
//   return DeliveryProfileRepostitoryImpl(dio);
// });
//
// final deliveryProfileStateProvider =
// StateNotifierProvider<FranchiseNotifier, DeliveryProfileState>(
//       (ref) => FranchiseNotifier(
//       ref.watch(deliveryProfileProvider)),
// );
//
// class DeliveryProfileState{
//   final bool isLoading;
//   final FranchiseModel? franchises;
//   final String? error;
//
//   DeliveryProfileState({required this.isLoading, this.franchises, this.error});
//
//   DeliveryProfileState copyWith(
//       {bool? isLoading, FranchiseModel? franchises, String? error}) {
//     return DeliveryProfileState(
//         isLoading: isLoading ?? this.isLoading,
//         franchises: franchises ?? this.franchises,
//         error: error ?? this.error
//     );
//   }
// }
//
// class FranchiseNotifier extends StateNotifier<DeliveryProfileState>{
//   final DeliveryProfileRepository _DeliveryProfileRepository;
//
//   FranchiseNotifier(this._DeliveryProfileRepository) : super(DeliveryProfileState(isLoading: true));
//
//   Future<void>fetchDeliveryProfile(BuildContext context) async {
//     state = state.copyWith(isLoading: true);
//     try{
//       WidgetsBinding.instance.addPostFrameCallback((_) async {
//         final franchise = await _DeliveryProfileRepository.fetchDeliveryProfile(context);
//         state = state.copyWith(isLoading: false, franchises: franchise);}
//       );
//     }catch(e){
//       state = state.copyWith(isLoading:false,error: e.toString());
//     }
//   }
// }