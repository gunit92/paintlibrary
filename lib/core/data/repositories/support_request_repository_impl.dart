import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/support_request_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_support_request.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/support_request_repository.dart';

class SupportRequestRepositoryImpl implements SupportRequestRepository{
  final DioClient _dio;
  SupportRequestRepositoryImpl(this._dio);

  @override
  Future<List<SupportRequestModel>> fetchSupportRequest(BuildContext context) async {
    try {
      final response = await _dio.get(context, ApiConfig.getSupportRequest);
      print(response);
      final responseModel = SupportRequestResponse.fromJson(response);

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
  Future<void> addSupportRequest(
      BuildContext context,
      WidgetRef ref,
      String name,
      String userType,
      String email,
      String mobilenumber,
      String feedbackdescription) async {
    try {
      final response = await _dio.post(context, "${ApiConfig.addSupportRequest}",data: {
        "name": name,
        "userType":userType,
        "email":email,
        "mobilenumber":mobilenumber,
        "feedbackdescription":feedbackdescription,
      });
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
