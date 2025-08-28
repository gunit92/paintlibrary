import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/delivery_more_details_model.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_delivery_more_detail.dart';
import 'package:paint_lib/core/data/models/wrapper/response_franchise.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/delivery_repository.dart';

class DeliveryRepostitoryImpl implements DeliveryRepository {
  final DioClient _dio;
  DeliveryRepostitoryImpl(this._dio);

  @override
  Future<List<FranchiseModel>> fetchDeliveryBoy(BuildContext context) async {
    try {
      final response = await _dio.get(
          context, ApiConfig.getAdminDeliveryBoy);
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
  Future<void> updateDeliveryBoy(
      String id,
      String newFirstName,
      String newLastName,
      // String newEmail,
      String newMobileNumber,
      String newAddress,
      String newLocation,
      BuildContext context,
      WidgetRef ref,
      ) async {
    try {
      final response = await _dio.put(context, '${ApiConfig.updateDeliveryBoy}$id',
        data: {
          'firstName': newFirstName,
          'lastName': newLastName,
          // 'email': newEmail,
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
  Future<void> toggleDelivery(
      BuildContext context, String id, int status) async {
    try {
      final response = await _dio.put(
          context, "${ApiConfig.toggleDeliveryBoy}$id",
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
  Future<List<FranchiseModel>> searchDeliveryBoy(
      BuildContext context, String name) async {
    final response = await _dio.get(context, ApiConfig.searchDeliveryBoy,
        queryParameters: {"searchValue": name});
    final responseModel = ResponseFranchise.fromJson(response);

    if (responseModel.statusCode == 200) {
      return responseModel.data ?? [];
    } else {
      throw Exception(responseModel.message);
    }
  }

  @override
  Future<DeliveryMoreDetailsModel?> fetchDeliveryMoreDetails(BuildContext context,String id) async {
    // try {
      // final authState = ref.watch(authStateProvider);
      // String id=authState.userId??'';
      final response = await _dio.get(context, "${ApiConfig.fetchDeliveryMoreDetail}$id");
      print(response);
      final responseModel = DeliveryMoreDetailResponse.fromJson(response);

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
  Future<String?> addDeliveryMoreDetails(BuildContext context, FormData form) async {
    // try {
    final response = await _dio.post(
      context,
      ApiConfig.addDeliveryMoreDetail,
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
