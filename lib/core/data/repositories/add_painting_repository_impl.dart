import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/add_painting_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_painting_list.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/add_painting_repository.dart';
import 'package:paint_lib/provider/auth_provider.dart';

class AddPaintingRepositoryImpl implements AddPaintingRepository {
  final DioClient _dio;

  AddPaintingRepositoryImpl(this._dio);

  @override
  Future<PaintingModel> addPaintings(
      BuildContext context, FormData painting) async {
    try {
      final response =
          await _dio.post(context, ApiConfig.addPainting, data: painting);
      print("-------------- response of add paintings");
      print(response);
      final responseModel = AddPaintingModel.fromJson(response);

      if (responseModel.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${responseModel.message}')),
        );
      }
      else{
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${responseModel.message}')),
        );
      }
      return responseModel.data??PaintingModel();
    } catch (e) {
      throw Exception('Failed to add product: $e');
    }
  }

  @override
  Future<PaintingModel> updatePaintings(
      BuildContext context, WidgetRef ref, String paintingCode, String productId,
      String damageStatus, String franchiseOwner, String paintingSet,int status ,String id) async {
    try {
      // final authState = ref.read(authStateProvider);
      // String id=authState.userId??'';
      final response =
      await _dio.put(context,"${ApiConfig.updatePainting}$id",
          data: {
              'paintingCode': paintingCode,
              // 'paintingCode': paintingCode,
              'productId': productId,
              'damageStatus': damageStatus,
              'franchiseOwner': franchiseOwner,
              'paintingSet': paintingSet,
              'status': status,
          }
      );
      print("-------------- response of add paintings");
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${responseModel.message}')),
        );
      }
      else{
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${responseModel.message}')),
        );
      }
      return responseModel.data??PaintingModel();
    } catch (e) {
      throw Exception('Failed to add product: $e');
    }
  }

  @override
  Future<List<PaintingModel>> fetchPaintings(BuildContext context,String id,) async {
    try {
      print("Fetching products from API: ${ApiConfig.getAllPaintings}${id}");

      final response = await _dio.get(context, ApiConfig.getAllPaintings+id);

      print("API Response: $response");

      final responseModel = ResponsePaintingList.fromJson(response);

      print(
          "Parsed Response: ${responseModel.statusCode}, Data: ${responseModel.data}");

      if (responseModel.statusCode == 200) {
        return responseModel.data ?? [];
      } else {
        print("Failed to load products: ${responseModel.message}");
        throw Exception('Failed to load products: ${responseModel.message}');
      }
    } catch (e) {
      print("Error fetching products: $e");
      throw Exception('Error: $e');
    }
  }

  @override
  Future<List<PaintingModel>> fetchPaintingsForReplacement(BuildContext context,String productId,String franchiseId,DateTime date) async {
    // try {
      // print("Fetching products from API: ${ApiConfig.getPaintingsForReplacement}");

      final response = await _dio.get(context, ApiConfig.getPaintingsForReplacement,queryParameters: {
        "franchiseOwnerId" : franchiseId,
        "date" :date.toString().substring(0,10),
        "productId" : productId,
      });

      print("Product ID ---------------- $productId");
      print("Franchise ID ---------------- $franchiseId");
      print("Date ---------------- $date");

      print("API Response: $response");

      final responseModel = ResponsePaintingList.fromJson(response);

      print(
          "Parsed Response: ${responseModel.statusCode}, Data: ${responseModel.data}");

      if (responseModel.statusCode == 200) {
        return responseModel.data ?? [];
      } else {
        print("Failed to load products: ${responseModel.message}");
        throw Exception('Failed to load products: ${responseModel.message}');
      }
    // } catch (e) {
    //   print("Error fetching products: $e");
    //   throw Exception('Error: $e');
    // }
  }

  @override
  Future<List<PaintingModel>> fetchFranchisePaintings(BuildContext context,WidgetRef ref,String productId) async {
    try {
      final authState = ref.read(authStateProvider);
      String id=authState.userId??'';
      // String product = productModel.id.toString();

      print("Fetching products from API: ${ApiConfig.getFranchisePaintings}${id}");

      final response = await _dio.get(context, ApiConfig.getFranchisePaintings,queryParameters: {
        "franchiseOwnerId" : id,
        "productId" : productId
      });

      print("API Response: $response");

      final responseModel = ResponsePaintingList.fromJson(response);

      print(
          "Parsed Response: ${responseModel.statusCode}, Data: ${responseModel.data}");

      if (responseModel.statusCode == 200) {
        return responseModel.data ?? [];
      } else {
        print("Failed to load products: ${responseModel.message}");
        throw Exception('Failed to load products: ${responseModel.message}');
      }
    } catch (e) {
      print("Error fetching products: $e");
      throw Exception('Error: $e');
    }
  }
}
