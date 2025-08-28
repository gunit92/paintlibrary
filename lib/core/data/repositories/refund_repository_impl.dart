import 'package:flutter/material.dart';
import 'package:flutter_riverpod/src/consumer.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/refund_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_refund.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/refund_repository.dart';

class RefundRepositoryImpl implements RefundRepository{
  final DioClient _dio;
  RefundRepositoryImpl(this._dio);

  @override
  Future<List<RefundModel>> fetchRefunds(BuildContext context,WidgetRef ref, String id) async {
    try {
      final response = await _dio.get(context, "${ApiConfig.getDeposits}$id");
      // print(response);
      final responseModel = RefundResponse.fromJson(response);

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
  Future<void> refundDeposits(BuildContext context,WidgetRef ref, String customerId, String type, String amount, String reason) async {
    try {
      // final authState = ref.watch(authStateProvider);
      // String id=authState.userId??'';
      final response = await _dio.post(context, "${ApiConfig.refundDeposits}",data: {
        "customerId": customerId,
        "type":type,
        "amount":amount,
        "reason":reason,
      });
      print(response);
      final responseModel = ServerStatus.fromJson(response);
      if(responseModel.code == 200){
        Fluttertoast.showToast(msg: responseModel.message.toString());
      }
      print(responseModel);
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
