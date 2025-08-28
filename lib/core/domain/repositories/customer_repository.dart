import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/customer_more_details_model.dart';
import 'package:paint_lib/core/data/models/customer_update_model.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';

abstract class CustomerRepository {
  Future<List<FranchiseModel>> fetchCustomer(BuildContext context);
  Future<List<CustomerUpdateModel>> fetchPendingRequests(BuildContext context);
  Future<void> approveRequest(BuildContext context,WidgetRef ref,String requestId);
  Future<void> rejectRequest(BuildContext context,WidgetRef ref,String requestId);
  Future<void> toggleCustomer(BuildContext context, String id, int status);
  Future<List<FranchiseModel>> searchCustomers(BuildContext context, String name);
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
      );

  Future<dynamic> subscribePlan(BuildContext context, String customerId,String planId);
  Future<dynamic> verifyPayment(BuildContext context, String orderId,String paymentId, String signature, String customerId,String planId);

  Future<CustomerMoreDetailsModel?> fetchCustomerMoreDetails(BuildContext context,String id);
  Future<String?> addCustomerMoreDetails(BuildContext context, FormData form);
}
