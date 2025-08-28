import 'package:flutter/material.dart';
import 'package:flutter_riverpod/src/consumer.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/notification_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_notification.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/notification_repository.dart';
import 'package:paint_lib/provider/auth_provider.dart';

class NotificationRepositoryImpl implements NotificationRepository{
  final DioClient _dio;
  NotificationRepositoryImpl(this._dio);

  @override
  Future<List<NotificationModel>> fetchNotification(BuildContext context,WidgetRef ref) async {
    // try {
      final authState = ref.read(authStateProvider);
      String id=authState.userId??'';
      print("-------->"+id);
      final userType = authState.userType;
      print("-------->"+userType.toString());
      final response = await _dio.get(context, "${ApiConfig.getNotification}$id",
          queryParameters: {
          "userType":userType
      }
      );
      // print(response);
      final responseModel = NotificationResponse.fromJson(response);

      if (responseModel.statusCode == 200) {
        return responseModel.data ?? [];
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    // } catch (e) {
    //   throw Exception('Error: $e');
    // }
  }
}
