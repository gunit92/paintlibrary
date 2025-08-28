import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_category.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/router/admin_routes.dart';

import '../../../../core/dio_client.dart';
import '../../api_config.dart';
import '../../domain/repositories/category_repository.dart';
import '../../domain/repositories/location_repository.dart';
import '../models/wrapper/response_location.dart';

class LocationRepositoryImpl implements LocationRepository {
  final DioClient _dio;
  LocationRepositoryImpl(this._dio);

  @override
  Future<void> addLocation(LocationModel location, BuildContext context) async {
    try {
      final response = await _dio.post(
        context,
        ApiConfig.addLocation,
        data: location.toJson(),
      );
      final responseModel = ServerStatus.fromJson(response);

      // Use a callback to access the context safely
      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
      }
    } catch (e) {
      throw Exception('Failed to generate OTP: $e');
    }
  }

  @override
  Future<void> getLocation(BuildContext context) {
    // TODO: implement getCategory
    throw UnimplementedError();
  }

  @override
  Future<void> updateLocation(
    String id,
    LocationModel location,
    BuildContext context,
  ) async {
    try {
      final response =
          await _dio.put(context, '${ApiConfig.updateLocation}/$id', data: {
        'country': location.country,
        'state': location.state,
        'city': location.city,
        'area': location.area,
        'pinCode': location.pinCode,
        'streetLocation': location.streetLocation,
      });
      final responseModel = ServerStatus.fromJson(response);
      if (responseModel.code == 200) {
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(
        //     content: Text('${responseModel.message}'),
        //   ),
        // );
      }
    } catch (e) {
      throw Exception('Failed to update Location:$e');
    }
  }

  @override
  Future<List<LocationModel>> getActiveLocation(BuildContext context) async {
    try {
      final response = await _dio.get(
        context,
        ApiConfig.getActiveLocation,
        // data: location.toJson(),
      );
      final responseModel = ResponseLocation.fromJson(response);

      // Use a callback to access the context safely
      if (responseModel.statusCode == 200) {
        List<LocationModel>? locations = responseModel.data;
        return locations??[];
      } else {
        return [];
      }
    } catch (e) {
      throw Exception('Failed to get location: $e');
    }
  }

  @override
  Future<List<LocationModel>> getAllLocation(BuildContext context) async {
    try {
      final response = await _dio.get(
        context,
        ApiConfig.getAllLocation,
        // data: location.toJson(),
      );
      final responseModel = ResponseLocation.fromJson(response);

      // Use a callback to access the context safely
      if (responseModel.statusCode == 200) {
        List<LocationModel>? locations = responseModel.data;
        return locations!;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception('Failed to get location: $e');
    }
  }

  @override
  Future<void> toggleStatus(
      String id, bool status, BuildContext context) async {
    try {
      final response = await _dio.put(
        context,
        '${ApiConfig.statusLocation}/$id',
        data: {'status': status},
      );

      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        print("in success");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
      } else {
        throw Exception('Failed to update status: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Failed to toggle category status: $e');
    }
  }

  @override
  Future<List<LocationModel>> searchLocation(
      String loc, BuildContext context) async {
    log(" ---- >>>>>>>>>>>>>> $loc ENTERED LOC");
    final response = await _dio.get(context, ApiConfig.searchLocation,
        queryParameters: {"searchValue": loc});
    final responseModel = ResponseLocation.fromJson(response);
    if (responseModel.statusCode == 200) {
      log("^_^ RESPONSE FOR SEARCH QUERY ^_^");
      // log(loc);
      return responseModel.data ?? [];
      // return responseModel.data ?? [];
    } else {
      log(response);
      throw Exception("Failed to search Location");
    }
  }
}
