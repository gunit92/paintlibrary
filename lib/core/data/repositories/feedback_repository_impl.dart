import 'package:flutter/material.dart';
import 'package:flutter_riverpod/src/consumer.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/feedback_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_feedback.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/feedback_repository.dart';
import 'package:paint_lib/provider/auth_provider.dart';

class FeedbackRepositoryImpl implements FeedbackRepository{
  final DioClient _dio;
  FeedbackRepositoryImpl(this._dio);

  @override
  Future<List<FeedbackModel>> fetchFeedback(BuildContext context,) async {
    try {
      final response = await _dio.get(context, ApiConfig.getFeedBack);
      print(response);
      final responseModel = FeedbackResponse.fromJson(response);

      if (responseModel.statusCode == 200) {
        return responseModel.data;
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<void> addFranchiseFeedback(
      BuildContext context,
      WidgetRef ref,
      String feedbackDescription
      ) async {
    try {
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';
      final response = await _dio.post(context, "${ApiConfig.getFranchiseFeedBack}",data: {
        "franchise_id": id,
        "feedback_description":feedbackDescription,
      });
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        Fluttertoast.showToast(
          msg: "Feedback Submitted Successfully",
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
  Future<void> addDeliveryFeedback(
      BuildContext context,
      WidgetRef ref,
      String feedbackDescription
      ) async {
    try {
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';
      final response = await _dio.post(context, "${ApiConfig.getDeliveryFeedBack}",data: {
        "deliveryboy_id": id,
        "feedback_description":feedbackDescription,
      });
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        Fluttertoast.showToast(
          msg: "${responseModel.message}",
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
  Future<void> addCustomerFeedback(
      BuildContext context,
      WidgetRef ref,
      String feedbackDescription
      ) async {
    try {
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';
      final response = await _dio.post(context, "${ApiConfig.getCustomerFeedBack}",data: {
        "customer_id": id,
        "feedback_description":feedbackDescription,
      });
      print(response);
      final responseModel = ServerStatus.fromJson(response);
      if(responseModel.code == 200){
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
}