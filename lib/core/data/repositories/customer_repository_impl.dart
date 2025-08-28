import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/customer_more_details_model.dart';
import 'package:paint_lib/core/data/models/customer_update_model.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_customer_more_detail.dart';
import 'package:paint_lib/core/data/models/wrapper/response_customer_update.dart';
import 'package:paint_lib/core/data/models/wrapper/response_franchise.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/customer_repository.dart';
import 'package:paint_lib/router/admin_routes.dart';

class CustomerRepositoryImpl implements CustomerRepository {
  final DioClient _dio;
  CustomerRepositoryImpl(this._dio);

  @override
  Future<List<FranchiseModel>> fetchCustomer(BuildContext context) async {
    try {
      final response = await _dio.get(
          context, ApiConfig.getAdminCustomer);
      print(response);
      final responseModel = ResponseFranchise.fromJson(response);

      if (responseModel.statusCode == 200) {
        return responseModel.data ?? [];
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<List<CustomerUpdateModel>> fetchPendingRequests(BuildContext context) async {
    try {
      final response = await _dio.get(context, ApiConfig.getPendingRequests);
      print(response);
      final responseModel = ResponseCustomerUpdate.fromJson(response);

      if (responseModel.statusCode == 200) {
        return responseModel.data ?? [];
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<void> approveRequest(
      BuildContext context,
      WidgetRef ref,
      String requestId
      ) async {
    try {
      final response = await _dio.post(context, "${ApiConfig.approvePendingRequest}$requestId");
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        Fluttertoast.showToast(
          msg: responseModel.message.toString(),
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<void> rejectRequest(
      BuildContext context,
      WidgetRef ref,
      String requestId
      ) async {
    try {
      final response = await _dio.post(context, "${ApiConfig.rejectPendingRequest}$requestId");
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        Fluttertoast.showToast(
          msg: responseModel.message.toString(),
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<void> toggleCustomer(
      BuildContext context, String id, int status) async {
    try {
      final response = await _dio.put(
          context, "${ApiConfig.toggleCustomer}$id",
          data: {'status': status});
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
      }
    } catch (e) {
      throw Exception('Failed to change the status: $e');
    }
  }

  @override
  Future<List<FranchiseModel>> searchCustomers(
      BuildContext context, String name) async {
    final response = await _dio.get(context, ApiConfig.searchCustomers,
        queryParameters: {"searchValue": name});
    final responseModel = ResponseFranchise.fromJson(response);
    if (responseModel.statusCode == 200) {
      log("_-`|`-_ RESPONSE FOR SEARCH QUERY _-`|`-_ ");
      return responseModel.data ?? [];
    } else {
      throw Exception(
          "_-`|`-_ FAILED TO SEARCH CUSTOMERS _-`|`-_ ${responseModel.message} ");
    }
  }

  @override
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
    try {
      final response = await _dio
          .put(context, '${ApiConfig.updateCustomerDetails}$id',
        data: {
          'firstName': newFirstName,
          'lastName': newLastName,
          'email': newEmail,
          'mobNo': newMobileNumber,
          'address': newAddress,
          'location': newLocation,
        },
      );
      final responseModel = ServerStatus.fromJson(response);
      if (responseModel.code == 200) {}
    } catch (e) {
      throw Exception('Failed to update Location: $e');
    }
  }

  @override
  Future<dynamic> subscribePlan(BuildContext context, String customerId, String planId) async {
    try {
      final response = await _dio.post(context, '${ApiConfig.subscriptionCreate}',
        data: {
          'customerId': customerId,
          'planId': planId,
        },
      );
      print(response);

      final responseModel = ServerStatus.fromJson(response);
      if (responseModel.code == 200) {
        print(responseModel);
        print(responseModel.data);
        return responseModel.data;
      }else if(responseModel.code == 400){
        Fluttertoast.showToast(msg: responseModel.message.toString());
      }
    } catch (e) {
      throw Exception('Failed to update Location: $e');
    }
  }

  @override
  Future<dynamic> verifyPayment(BuildContext context, String orderId, String paymentId, String signature, String customerId, String planId) async {
    try {
      final response = await _dio.post(context, '${ApiConfig.verifyPayment}',
        data: {
          'orderId': orderId,
          'paymentId': paymentId,
          'signature': signature,
          'customerId': customerId,
          'planId': planId,
        },
      );
      print(response);

      final responseModel = ServerStatus.fromJson(response);
      if (responseModel.code == 200) {
        Fluttertoast.showToast(msg: responseModel.message.toString(), timeInSecForIosWeb: 3);

        context.goNamed(AppRouteAdmin.homepage.name);
        // return responseModel.data;

      }
    } catch (e) {
      throw Exception('Failed to update Location: $e');
    }
  }

  @override
  Future<CustomerMoreDetailsModel?> fetchCustomerMoreDetails(BuildContext context,String id) async {
    // try {
      final response = await _dio.get(context, "${ApiConfig.fetchCustomerMoreDetail}$id");
      print(response);
      final responseModel = CustomerMoreDetailsResponse.fromJson(response);

      if (responseModel.statusCode == 200) {
        return responseModel.data;
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    // } catch (e) {
    //   throw Exception('Error: $e');
    // }
  }

  @override
  Future<String?> addCustomerMoreDetails(BuildContext context, FormData form) async {
    // try {
    final response = await _dio.post(
      context,
      ApiConfig.addCustomerMoreDetail,
      data: form,
    );
    print(response);
    print(form.fields);
    print(form.files);
    final responseModel = ServerStatus.fromJson(response);

    print(responseModel);
    if (responseModel.code == 200) {
      print(
          "===============> RESPONSE WHEN PRODUCT ADDED ${responseModel.data}");
      return responseModel.data['_id'];
    }
    return null;
    // } catch (e) {
    //   throw Exception('Failed to add product: $e');
    // }
  }
}
