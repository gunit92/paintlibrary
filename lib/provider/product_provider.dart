import 'package:dio/dio.dart';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/core/data/models/review_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_product_availability.dart';
import 'package:paint_lib/core/data/repositories/product_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/product_repository.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final productProvider = Provider<ProductRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return ProductRepositoryImpl(dio);
});

final productStateProvider =
    StateNotifierProvider<ProductNotifier, ProductState>(
        (ref) => ProductNotifier(
              ref.watch(productProvider),
            ));

class ProductState {
  final bool isLoading;
  final List<ProductsModel>? products;
  final List<ReviewModel>? reviews;
  final List<ProductsModel>? productsbyLocation;
  final List<ProductsModel>? newArrivals;
  Map<String,List<ProductsModel>>? productByCategory;
  final ProductsModel? productModel;
  final ProductAvailability? productAvailability;
  final String? error;
  final String? productId;

  ProductState(
      {required this.isLoading,
      this.products,
      this.reviews,
      this.productsbyLocation,
      this.newArrivals,
      this.productByCategory,
      this.error,
      this.productModel,
      this.productId,
      this.productAvailability

      });

  ProductState copyWith(
      {bool? isLoading,
      List<ProductsModel>? products,
      List<ReviewModel>? reviews,
      List<ProductsModel>? productsbyLocation,
      List<ProductsModel>? newArrivals,
      Map<String,List<ProductsModel>>? productByCategory,
      String? error,
      String? productId,
      ProductAvailability? productAvailability,
      }) {
    return ProductState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      products: products ?? this.products,
      reviews: reviews ?? this.reviews,
      productsbyLocation: productsbyLocation??this.productsbyLocation,
      newArrivals: newArrivals ?? this.newArrivals,
      productByCategory: productByCategory ?? this.productByCategory,
      productModel: productModel ?? this.productModel,
      productId: productId ?? this.productId,
      productAvailability: productAvailability,
    );
  }
}

class ProductNotifier extends StateNotifier<ProductState> {
  final ProductRepository _productRepository;

  ProductNotifier(this._productRepository)
      : super(ProductState(isLoading: true));

  Future<void> fetchProducts(BuildContext context) async {
    try {
      print("Fetching products...");

      final products = await _productRepository.fetchProducts(context);

      print("Products fetched successfully: ${products.length}");

      state = state.copyWith(isLoading: false, products: products);
    } catch (e) {
      print("Error while fetching products: $e");

      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchProductsForReplacement(BuildContext context,String franchiseId,DateTime date) async {
    try {
      print("Fetching products...");

      final products = await _productRepository.fetchProductsForReplacement(context,franchiseId,date);

      print("Products fetched successfully: ${products.length}");

      state = state.copyWith(isLoading: false, products: products);
    } catch (e) {
      print("Error while fetching products: $e");

      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchActiveProducts(BuildContext context) async {
    try {
      print("Fetching products...");

      final products = await _productRepository.fetchActiveProducts(context);

      print("Products fetched successfully: ${products.length}");

      state = state.copyWith(isLoading: false, products: products);
    } catch (e) {
      print("Error while fetching products: $e");

      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchFranchiseProducts(BuildContext context,WidgetRef ref) async {
    try {
      print("Fetching products...");

      final products = await _productRepository.fetchFranchiseProducts(context,ref);

      print("Products fetched successfully: ${products.length}");

      state = state.copyWith(isLoading: false, products: products);
    } catch (e) {
      print("Error while fetching products: $e");

      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchNewArrivals(BuildContext context) async {
    try {
      print("Fetching products...");

      final products = await _productRepository.fetchNewArrivals(context);

      print("Products fetched successfully: ${products.length}");

      state = state.copyWith(isLoading: false, newArrivals: products);
    } catch (e) {
      print("Error while fetching products: $e");

      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchProductsByCategory(BuildContext context,String id) async {
    try {
      print("Fetching products...");

      final products = await _productRepository.fetchProductsByCategory(context,id);

      print("Products fetched successfully: ${products.length}");

      var categoryProduct=state.productByCategory;
      if(categoryProduct!=null)
      categoryProduct.addAll({id:products});
      else
      categoryProduct={id:products};
      print(state.productByCategory);
      print(categoryProduct);
      state = state.copyWith(isLoading: false, productByCategory: categoryProduct);
    } catch (e) {
      print("Error while fetching products: $e");

      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchProductsByLocation(BuildContext context,String id) async {
    try {
      print("Fetching products...");

      final products = await _productRepository.fetchProductsByLocation(context,id);

      print("Products fetched successfully: ${products.length}");

      state = state.copyWith(isLoading: false, productsbyLocation: products);
    } catch (e) {
      print("Error while fetching products: $e");

      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchProductsById(BuildContext context,WidgetRef ref,String id) async {
    try {
      print("Fetching products...");

      final productAvailability = await _productRepository.fetchProductsById(context,ref,id);

      print("Products fetched successfully: ${productAvailability}");
      state = state.copyWith(isLoading: false, productAvailability: productAvailability);
    } catch (e) {
      print("Error while fetching products: $e");
      state = state.copyWith(isLoading: false,);
    }
    return null;
  }

  Future<void> addProducts(
    FormData product,
    BuildContext context,
  ) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final productId =
            await _productRepository.addProducts(context, product);
        if (productId != null) {
          state = state.copyWith(isLoading: false, productId: productId);
        } else {
          state = state.copyWith(
              isLoading: false, error: 'Product creation failed');
        }
        await _productRepository.fetchProducts(context);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<bool> toggleProduct(BuildContext context, String productId,
      bool newStatus, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _productRepository.toggleProduct(context, productId, newStatus);

      state = state.copyWith(isLoading: false);

      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<void> updateProduct(
    String id,
    ProductsModel product,
    BuildContext context,
  ) async {
    state = state.copyWith(isLoading: true);

    try {
      await _productRepository.updateProduct(id, product, context);
      final updatedProduct = await _productRepository.fetchProducts(context);
      state = state.copyWith(isLoading: false, products: updatedProduct);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> deleteProduct(
    String id,
    BuildContext context,
  ) async {
    state = state.copyWith(isLoading: true);
    try {
      await _productRepository.deleteProduct(id, context);
      final deletedProduct = await _productRepository.fetchProducts(context);
      state = state.copyWith(isLoading: false, products: deletedProduct);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> notifyMe(
      BuildContext context,
      WidgetRef ref,
      String userId,
      String productId
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _productRepository.notifyMe(context,ref,userId,productId);
      // WidgetsBinding.instance.addPostFrameCallback((_) async {
      //   final notify = await _productRepository.notifyMe(context,ref,userId,productId);
      //   state = state.copyWith(isLoading: false, products: notify);
      // });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> deletePaintings(
      BuildContext context,
      ProductsModel product,
      int index,
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      await _productRepository.deletePaintings(context,product,index);
      final deletedPainting = await _productRepository.fetchProducts(context);
      state = state.copyWith(isLoading: false, products: deletedPainting);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> toggleProducts(
      BuildContext context, String id, int status) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final toggleProducts =
        _productRepository.toggleProducts(context, id, status);
        state = state.copyWith(isLoading: false);

        log("THIS IS RESPONSE --->>>>> $toggleProducts $id $status");
      });
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }
  Future<void> updateProductImage(
      BuildContext context, String id, FormData data) async {
    state = state.copyWith(isLoading: true);
    try {
        final toggleProducts =
        _productRepository.updateProductImage(context, id, data);
        state = state.copyWith(isLoading: false);
        log("THIS IS RESPONSE --->>>>> $toggleProducts $id $data");
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> fetchTrendingReports(BuildContext context) async {
    try {
      // print("Fetching products...");

      final products = await _productRepository.fetchTrendingReports(context);

      print("Products fetched successfully: ${products.length}");

      state = state.copyWith(isLoading: false, products: products);
    } catch (e) {
      print("Error while fetching products: $e");

      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchFranchiseTrendingReports(BuildContext context,WidgetRef ref) async {
    try {
      // print("Fetching products...");

      final products = await _productRepository.fetchFranchiseTrendingReports(context,ref);

      print("Products fetched successfully: ${products.length}");

      state = state.copyWith(isLoading: false, products: products);
    } catch (e) {
      print("Error while fetching products: $e");

      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> replaceFullProduct(
      BuildContext context,String orderId,String newProductId,String newPainting,String franchiseId
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      await _productRepository.replaceFullProduct(
        context,
        orderId,
        newProductId,
        newPainting,
        franchiseId
      );
      // final product = await _productRepository.replaceFullProduct(context,orderId,newProductId,newPainting,franchiseId);
      // state = state.copyWith(isLoading: false, products: product);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> replaceOnlyPainting(
      BuildContext context,String orderId,String newProductId,String newPainting,String franchiseId
      ) async {
    state = state.copyWith(isLoading: true);
    try {
      await _productRepository.replaceFullProduct(
          context,
          orderId,
          newProductId,
          newPainting,
          franchiseId
      );
      // final product = await _productRepository.replaceFullProduct(context,orderId,newProductId,newPainting,franchiseId);
      // state = state.copyWith(isLoading: false, products: product);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }


  Future<void> getReviews(BuildContext context,String id) async {
    try {
      print("Fetching products...");

      final reviews = await _productRepository.getReviews(context,id);

      print("Products fetched successfully: ${reviews.length}");

      state = state.copyWith(isLoading: false, reviews: reviews);
    } catch (e) {
      print("Error while fetching products: $e");

      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }
}
