import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_franchise.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/franchise_customer_repository.dart';
import 'package:paint_lib/provider/auth_provider.dart';

class FranchiseCustomerRepositoryImpl implements FranchiseCustomerRepository{
  final DioClient _dio;
  FranchiseCustomerRepositoryImpl(this._dio);

  @override
  Future <List<FranchiseModel>> fetchFranchiseCustomer(BuildContext context,WidgetRef ref) async {
    try {
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';
      final response = await _dio.get(context, "${ApiConfig.getCustomer}$id");
      print("----------------------Franchise Response Data>$response<--------------");
      final responseModel =
      ResponseFranchise.fromJson(response);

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
  Future<List<FranchiseModel>> searchCustomer(
      BuildContext context, String name,WidgetRef ref) async {
    final authState = ref.watch(authStateProvider);
    String id=authState.userId??'';
    final response = await _dio.get(context, "${ApiConfig.searchCustomer}$id",
        queryParameters: {"searchValue": name});
    final responseModel = ResponseFranchise.fromJson(response);
    if (responseModel.statusCode == 200) {
      return responseModel.data ?? [];
    } else {
      throw Exception(responseModel.message);
    }
  }

  @override
  Future<void> toggleCustomer(
      BuildContext context, String id, int status) async {
    try {
      final response = await _dio.put(
          context, "https://api.paintlib.in/api/auth/customer/toggle/$id",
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
}