import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_franchise.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/franchise_delivery_boy_repository.dart';
import 'package:paint_lib/provider/auth_provider.dart';

import '../../../provider/orders_provider.dart';
import '../models/wrapper/server_status.dart';

class FranchiseDeliveryBoyRepositoryImpl implements FranchiseDeliveryBoyRepository{
  final DioClient _dio;
  FranchiseDeliveryBoyRepositoryImpl(this._dio);

  @override
  Future <List<FranchiseModel>> fetchFranchiseDeliveryBoy(BuildContext context, WidgetRef ref) async {
    try {
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';
      final response = await _dio.get(context, "${ApiConfig.getDeliveryBoy}$id");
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

  Future <List<FranchiseModel>> fetchDeliveryBoyByFranchise(BuildContext context, WidgetRef ref,String id) async {
    try {
      // final authState = ref.watch(authStateProvider);
      // String id=authState.userId??'';
      final response = await _dio.get(context, "${ApiConfig.getDeliveryBoy}$id");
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
  Future<List<FranchiseModel>> searchDeliveryBoy(
      BuildContext context, String name,WidgetRef ref) async {
    final authState = ref.watch(authStateProvider);
    String id=authState.userId??'';
    final response = await _dio.get(context, "${ApiConfig.searchFranchiseDeliveryBoy}$id",
        queryParameters: {"searchValue": name});
    final responseModel = ResponseFranchise.fromJson(response);
    if (responseModel.statusCode == 200) {
      return responseModel.data ?? [];
    } else {
      throw Exception(responseModel.message);
    }
  }

  @override
  Future<void> toggleDeliveryBoy(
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
  Future<void> scanQrCode(
      BuildContext context,
      WidgetRef ref,
      String orderId,
      String deliveryBoyId,
      String paintingId,
      String qrCode ) async {
    try{
      final response = await _dio.post(context, '${ApiConfig.scanQrCodeFunctionality}',
        data: {
          'orderId': orderId,
          'deliveryBoyId': deliveryBoyId,
          'paintingId': paintingId,
          'qrCode': qrCode,
        },
      );
      print(response);

      final responseModel = ServerStatus.fromJson(response);
      if (responseModel.code == 200) {
        print(responseModel);
        print(responseModel.data);
        return responseModel.data;
      }
    }catch(e){
      throw Exception("Failed: $e");
    }
  }

  Future <void> postOtpVerify(BuildContext context, WidgetRef ref,String id,String otp) async {
    try {
      // final authState = ref.watch(authStateProvider);
      // String id=authState.userId??'';
      final response = await _dio.post(context, "${ApiConfig.scanQrCodeOtpVerify}",data: {
        "orderId":id,
        "otp":int.parse(otp)
      });
      print("----------------------Franchise Response Data>$response<--------------");
      final responseModel =
      ResponseFranchise.fromJson(response);

      if (responseModel.statusCode == 200) {
        Fluttertoast.showToast(msg: responseModel.message.toString());

        ref.read(ordersStateProvider.notifier).fetchDeliveryOrders(context, ref);
        Navigator.pop(context);
        Navigator.pop(context);
        // return responseModel.data ?? [];
      } else {
        Fluttertoast.showToast(msg: responseModel.message.toString());
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}