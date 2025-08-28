// import 'package:flutter/material.dart';
// import 'package:paint_lib/core/api_config.dart';
// import 'package:paint_lib/core/data/models/franchise_model.dart';
// import 'package:paint_lib/core/data/models/wrapper/response_franchise.dart';
// import 'package:paint_lib/core/data/models/wrapper/response_user.dart';
// import 'package:paint_lib/core/dio_client.dart';
// import 'package:paint_lib/core/domain/repositories/delivery_profile_repository.dart';
// import 'package:paint_lib/core/domain/repositories/delivery_repository.dart';
// import 'package:paint_lib/core/domain/repositories/franchise_repository.dart';
// import 'package:paint_lib/core/domain/repositories/profile_repository.dart';
//
// import '../models/wrapper/server_status.dart';
//
// class DeliveryProfileRepostitoryImpl implements DeliveryProfileRepository{
//   final DioClient _dio;
//   DeliveryProfileRepostitoryImpl(this._dio);
//
//   @override
//   Future <FranchiseModel> fetchDeliveryProfile(BuildContext context) async {
//     try {
//       final response = await _dio.get(context, "${ApiConfig.deliveryProfile}67137b6648e1848f4d637cb7");
//       print(response);
//       final responseModel =
//       ResponseUser.fromJson(response);
//
//       if (responseModel.statusCode == 200) {
//         return responseModel.data;
//       } else {
//         throw Exception('Failed to load categories: ${responseModel.message}');
//       }
//     } catch (e) {
//       throw Exception('Error: $e');
//     }
//   }
// }