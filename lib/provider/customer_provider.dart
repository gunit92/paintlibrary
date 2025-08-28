import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/customer_more_details_model.dart';
import 'package:paint_lib/core/data/models/customer_update_model.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/repositories/customer_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/customer_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final customerProvider = Provider<CustomerRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return CustomerRepositoryImpl(dio);
}); // Create a new instance of your repository

final customerStateProvider =
    StateNotifierProvider<FranchiseNotifier, CustomerState>(
  (ref) => FranchiseNotifier(
      ref.watch(customerProvider)), // Initialize with the repository
);

class CustomerState {
  final bool isLoading;
  final dynamic paymentDetails;
  final List<FranchiseModel>? franchises;
  final List<CustomerUpdateModel>? updateCustomers;
  final CustomerMoreDetailsModel? customerMoreDetails;
  final String? error;

  CustomerState({required this.isLoading, this.franchises,this.updateCustomers, this.paymentDetails, this.customerMoreDetails,this.error});

  CustomerState copyWith(
      {bool? isLoading, List<FranchiseModel>? franchises,List<CustomerUpdateModel>? updateCustomers, dynamic paymentDetails,CustomerMoreDetailsModel? customerMoreDetails,String? error}) {
    print("paymentDetails");
    print(paymentDetails);
    return CustomerState(
        isLoading: isLoading ?? this.isLoading,
        franchises: franchises ?? this.franchises,
        updateCustomers: updateCustomers ?? this.updateCustomers,
        paymentDetails: paymentDetails ?? this.paymentDetails,
        customerMoreDetails: customerMoreDetails,
        error: error ?? this.error);
  }
}

class FranchiseNotifier extends StateNotifier<CustomerState> {
  final CustomerRepository _CustomerRepository;

  FranchiseNotifier(this._CustomerRepository)
      : super(CustomerState(isLoading: true));

  Future<void> fetchCustomer(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final franchise = await _CustomerRepository.fetchCustomer(context);
        state = state.copyWith(isLoading: false, franchises: franchise);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchPendingRequests(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final customerUpdate = await _CustomerRepository.fetchPendingRequests(context);
        state = state.copyWith(isLoading: false, updateCustomers: customerUpdate);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> approveRequest(
      BuildContext context,
      WidgetRef ref,
      String requestId
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _CustomerRepository.approveRequest(context,ref,requestId);
      // WidgetsBinding.instance.addPostFrameCallback((_) async {
      //   final approved = await _CustomerRepository.approveRequest(context, ref, requestId);
      //   state = state.copyWith(isLoading: false, updateCustomers: approved);
      // });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> rejectRequest(
      BuildContext context,
      WidgetRef ref,
      String requestId
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _CustomerRepository.rejectRequest(context,ref,requestId);
      // WidgetsBinding.instance.addPostFrameCallback((_) async {
      //   final approved = await _CustomerRepository.approveRequest(context, ref, requestId);
      //   state = state.copyWith(isLoading: false, updateCustomers: approved);
      // });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }


  Future<void> toggleCustomer(
      BuildContext context, String id, int status) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final toggledFranchise =
            _CustomerRepository.toggleCustomer(context, id, status);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> searchCustomers(String name, BuildContext context) async {
    state = state.copyWith(isLoading: true);
    try {
      final customer = await _CustomerRepository.searchCustomers(context, name);

      state = state.copyWith(isLoading: false, franchises: customer);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> updateCustomer(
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
    state = state.copyWith(isLoading: false);
    try {
      await _CustomerRepository.updateCustomer(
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
      final customers = await _CustomerRepository.fetchCustomer(context);
      state = state.copyWith(isLoading: false, franchises: customers);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<dynamic> subscribePlan(BuildContext context, String customerId, String planId) async {
    state = state.copyWith(isLoading: true);
    try {
      final payment = await _CustomerRepository.subscribePlan(context,customerId,planId);
      print(payment);
      state = state.copyWith(isLoading: false, paymentDetails:payment);
      return payment;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> verifyPayment(BuildContext context, String orderId, String paymentId, String signature, String customerId, String planId) async {
    state = state.copyWith(isLoading: true);
    try {
      final payment = await _CustomerRepository.verifyPayment(context, orderId, paymentId, signature, customerId, planId);
      state = state.copyWith(isLoading: false,paymentDetails:payment);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchCustomerMoreDetails(BuildContext context,String id) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final customerMoreDetail = await _CustomerRepository.fetchCustomerMoreDetails(context,id);
        state = state.copyWith(isLoading: false, customerMoreDetails: customerMoreDetail);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addCustomerMoreDetails(
      FormData product,
      BuildContext context,
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      final productId = await _CustomerRepository.addCustomerMoreDetails(context, product);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
