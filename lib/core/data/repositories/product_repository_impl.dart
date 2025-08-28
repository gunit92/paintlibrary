import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/core/data/models/review_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_product_availability.dart';
import 'package:paint_lib/core/data/models/wrapper/response_product_details.dart';
import 'package:paint_lib/core/data/models/wrapper/response_products.dart';
import 'package:paint_lib/core/data/models/wrapper/response_rating.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/product_repository.dart';
import 'package:paint_lib/provider/auth_provider.dart';

import '../../../router/admin_routes.dart';

class ProductRepositoryImpl implements ProductRepository {
  final DioClient _dio;
  ProductRepositoryImpl(this._dio);

  @override
  Future<List<ProductsModel>> fetchProducts(BuildContext context) async {
    try {
      print("Fetching products from API: ${ApiConfig.getAllProducts}");

      final response = await _dio.get(context, ApiConfig.getAllProducts);

      print("API Response: $response");

      final responseModel = ResponseProducts.fromJson(response);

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

  Future<List<ProductsModel>> fetchProductsForReplacement(BuildContext context,String franchiseId,DateTime date) async {
    try {

      final response = await _dio.get(context,ApiConfig.getProductsForReplacement,queryParameters: {
        "franchiseOwnerId" : franchiseId,
        "date" :date.toString().substring(0,10),
      });

      print("API Response: $response");

      final responseModel = ResponseProducts.fromJson(response);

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
  Future<List<ProductsModel>> fetchActiveProducts(BuildContext context) async {
    try {
      print("Fetching products from API: ${ApiConfig.getActiveProducts}");

      final response = await _dio.get(context, ApiConfig.getActiveProducts);

      print("API Response: $response");

      final responseModel = ResponseProducts.fromJson(response);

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
  Future<List<ProductsModel>> fetchFranchiseProducts(BuildContext context,WidgetRef ref) async {
    try {
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';
      print("Fetching products from API: ${ApiConfig.getFranchiseProducts}$id");

      final response = await _dio.get(context, "${ApiConfig.getFranchiseProducts}$id");

      print("API Response: $response");

      final responseModel = ResponseProducts.fromJson(response);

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
  Future<List<ProductsModel>> fetchNewArrivals(BuildContext context) async {
    try {
      print("Fetching products from API: ${ApiConfig.fetchNewArrivals}");

      final response = await _dio.get(context, ApiConfig.fetchNewArrivals);

      print("API Response: $response");

      final responseModel = ResponseProducts.fromJson(response);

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
  Future<List<ProductsModel>> fetchProductsByCategory(BuildContext context,String id) async {
    try {
      print("Fetching products from API: ${ApiConfig.getProductByCategory}${id}");

      final response = await _dio.get(context, ApiConfig.getProductByCategory+id);

      print("API Response: $response");

      final responseModel = ResponseProducts.fromJson(response);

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
  Future<List<ProductsModel>> fetchProductsByLocation(BuildContext context,String id) async {
    try {
      print("Fetching products from API: ${ApiConfig.getProductByLocation}${id}");

      final response = await _dio.get(context, ApiConfig.getProductByLocation+id);

      print("API Response: $response");

      final responseModel = ResponseProducts.fromJson(response);

      print(
          "Parsed Response: ${responseModel.statusCode}, Data: ${responseModel.data}");

      if (responseModel.statusCode == 200) {
        return responseModel.data ?? [];
      } else {
        print("Failed to load products: ${responseModel.message}");
        // throw Exception('Failed to load products: ${responseModel.message}');
        return [];
      }
    } catch (e) {
      print("Error fetching products: $e");
      // throw Exception('Error: $e');
      return [];

    }
  }

  @override
  Future<ProductAvailability?> fetchProductsById(BuildContext context,WidgetRef ref,String id) async {
    try {
      final auth= ref.read(authStateProvider);

      print("Fetching products from API: ${ApiConfig.fetchProductsById}${id}");
      print("Fetching products from API: ${auth.userId}");

      final response = await _dio.get(context, ApiConfig.fetchProductsById+id,queryParameters:auth.userId!=null? {
        'userId':auth.userId.toString()
      }:null);

      print("API Response: $response");

      final responseModel = ResponseProductsDetails.fromJson(response);

      print(
          "Parsed Response: ${responseModel.statusCode}, Data: ${responseModel.data}");

      if (responseModel.statusCode == 200) {
        return responseModel.data;
      } else {
        print("Failed to load products: ${responseModel.message}");
        throw Exception('Failed to load products: ${responseModel.message}');
      }
    } catch (e) {
      ref.read(authStateProvider.notifier).signOut();
      context.pushNamed(AppRouteAdmin.homepage.name);
    }
  }

  @override
  Future<String?> addProducts(BuildContext context, FormData product) async {
    // try {
      final response = await _dio.post(
        context,
        ApiConfig.postProduct,
        data: product,
      );
      print(response);
      print(product.fields);
      print(product.files);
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

  @override
  Future<bool> toggleProduct(BuildContext context, String productId, bool newStatus) async {
    try {
      final data = {
        'status': newStatus,
      };
      final response = await _dio.put(
        context,
        '${ApiConfig.statusProduct}$productId',
        data: data,
      );
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
        return true;
      } else {
        print("Failed to toggle product status: ${responseModel.message}");
        return false;
      }
    } catch (e) {
      print("Error toggling product status: $e");
      throw Exception('Failed to toggle product status: $e');
    }
  }

  @override
  Future<void> updateProduct(String id, ProductsModel product, BuildContext context,) async {
    try {
      final response =
          await _dio.put(context, '${ApiConfig.updateProduct}$id', data: {
        'title': product.title,
        'category': product.category,
        'franchiseOwner': product.supplier,
        'paintingType': product.paintingType,
        'canvaType': product.canvaType,
        'size': product.size,
        'frameType': product.frameType,
        'supplier': product.supplier,
        'originalPrice': product.originalPrice,
        'discount': product.discount,
        'totalPrice': product.totalPrice,
        'description': product.description,
        'purcheseDate': product.purchaseDate.toString(),
        'sourceContry': product.sourceCountry,
        'sourceCode': product.sourceCode,
        'images': product.images,
        'artist': product.artist,
        'remark': product.remark,
        'paintingSet': product.paintingSet,
        'quantity': product.quantity,
      });
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {}
    } catch (e) {
      throw Exception('Failed to update product: $e');
    }
  }

  @override
  Future<void> deleteProduct(String id, BuildContext context) async {
    try {
      final response =
          await _dio.delete(context, '${ApiConfig.deleteProduct}$id');
      // final responseModel = ServerStatus.fromJson(response);
      print("DELETE TESTING FOR PRODUCT");
      // if (responseModel.code == 200) {
      //   print("Product deleted successfully $id");
      // }
    } catch (e) {
      throw Exception('Failed to delete product $e');
    }
  }

  @override
  Future<String?> notifyMe(BuildContext context,WidgetRef ref,String userId,String productId) async {
    // try {
    final response = await _dio.post(context, ApiConfig.notifyMeEndPoint, data:{
      "userId": userId,
      "productId": productId
    },
    );
    final responseModel = ServerStatus.fromJson(response);

    print(responseModel);
    if (responseModel.code == 200) {
      Fluttertoast.showToast(
        msg: responseModel.message.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      return responseModel.data['_id'];
    } else{
      Fluttertoast.showToast(
        msg: responseModel.message.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
    return null;
    // } catch (e) {
    //   throw Exception('Failed to add product: $e');
    // }
  }

  @override
  Future<void> deletePaintings(BuildContext context, ProductsModel product, int index) async {
    try {
      // int index = 0;
      final String productId = product.productId.toString();
      final response =
      await _dio.delete(context, '${ApiConfig.deletePaintings}$productId',
          data: {'filenames':[product.images![index]]});
      // final responseModel = ServerStatus.fromJson(response);
      print("DELETE TESTING FOR PRODUCT");
      // if (responseModel.code == 200) {
      //   print("Product deleted successfully $id");
      // }
    } catch (e) {
      throw Exception('Failed to delete product $e');
    }
  }

  @override
  Future<void> toggleProducts(BuildContext context, String id, int status) async {
    try {
      final response = await _dio.put(
          context, '${ApiConfig.toggleProduct}$id',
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
  Future<void> updateProductImage(BuildContext context, String id, FormData data) async {
    // try {
      final response = await _dio.put(
          context, '${ApiConfig.updateProductImages}$id',
          data: data);
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
      }
    // } catch (e) {
    //   throw Exception('Failed to change the status: $e');
    // }
  }

  @override
  Future<List<ProductsModel>> fetchTrendingReports(BuildContext context) async {
    try {
      // print("Fetching products from API: ${ApiConfig.getAllProducts}");

      final response = await _dio.get(context, ApiConfig.getTrendingReports);

      print("API Response: $response");

      final responseModel = ResponseProducts.fromJson(response);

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
  Future<List<ProductsModel>> fetchFranchiseTrendingReports(BuildContext context,WidgetRef ref) async {
    try {
      // print("Fetching products from API: ${ApiConfig.getAllProducts}");
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';

      final response = await _dio.get(context, "${ApiConfig.getFranchiseTrendingReports}$id");

      print("API Response: $response");

      final responseModel = ResponseProducts.fromJson(response);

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
  Future<void> replaceFullProduct(
      BuildContext context,String orderId,String newProductId,String newPainting,String franchiseId
      ) async {
    try {
      print("OrderID This is replaceFullProduct------------$orderId");
      final response = await _dio.put(context, "${ApiConfig.replaceFullProduct}$franchiseId",
        data: {
          'orderId': orderId,
          'newProductId': newProductId,
          'newPainting': newPainting,
        },
      );
      // print(response);
      final responseModel = ServerStatus.fromJson(response);
      // print(responseModel);
      if (responseModel.code == 200) {
        Fluttertoast.showToast(msg: responseModel.message.toString());
        print("In Success");

        context.goNamed(AppRouteAdmin.allOrders.name);

      }
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<void> replaceOnlyPainting(
      BuildContext context,String orderId,String newProductId,String newPainting,String franchiseId
      ) async {
    try {
      final response = await _dio.put(
        context,
        '${ApiConfig.replaceOnlyPainting}$franchiseId',
        data: {
          'orderId': orderId,
          'newProductId': newProductId,
          'newPainting': newPainting,
        },
      );
      print("OrderID This is replaceOnlyPainting ------------$orderId");
      // print(response);
      final responseModel = ServerStatus.fromJson(response);
      // print(responseModel);
      if (responseModel.code == 200) {
        Fluttertoast.showToast(msg: responseModel.message.toString());
        print("In Success");
        Navigator.of(context).pop();
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<List<ReviewModel>> getReviews(BuildContext context,String id) async {
    try {
      print("Fetching reviews from API: ${ApiConfig.getReviews}");

      final response = await _dio.get(context, "${ApiConfig.getReviews}${id}");

      print("API Response: $response");

      final responseModel = ResponseRating.fromJson(response);

      print("Parsed Response: ${responseModel.statusCode}, Data: ${responseModel.data}");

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
