import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/core/data/models/review_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_product_availability.dart';

abstract class ProductRepository {
  Future<List<ProductsModel>> fetchProducts(BuildContext context);
  Future<List<ProductsModel>> fetchProductsForReplacement(BuildContext context,String franchiseId,DateTime date);
  Future<List<ProductsModel>> fetchActiveProducts(BuildContext context);
  Future<List<ProductsModel>> fetchFranchiseProducts(BuildContext context,WidgetRef ref);
  Future<List<ProductsModel>> fetchNewArrivals(BuildContext context);
  Future<List<ProductsModel>> fetchProductsByCategory(BuildContext context,String id);
  Future<List<ProductsModel>> fetchProductsByLocation(BuildContext context,String id);
  Future<ProductAvailability?> fetchProductsById(BuildContext context,WidgetRef ref,String id);
  Future<String?> addProducts(BuildContext context, FormData product);
  Future<bool> toggleProduct(BuildContext context, String productId, bool newStatus);
  Future<void> updateProduct(String id, ProductsModel product, BuildContext context);
  Future<void> deleteProduct(String id, BuildContext context);
  Future<void> notifyMe(BuildContext context,WidgetRef ref,String userId,String productId);
  Future<void> deletePaintings(BuildContext context, ProductsModel product, int index);
  Future<void> toggleProducts(BuildContext context,String id, int status);
  Future<void> updateProductImage(BuildContext context,String id, FormData data);
  Future<List<ProductsModel>> fetchTrendingReports(BuildContext context);
  Future<List<ProductsModel>> fetchFranchiseTrendingReports(BuildContext context,WidgetRef ref);
  Future<void> replaceFullProduct(BuildContext context,String orderId,String newProductId,String newPainting,String franchiseId);
  Future<void> replaceOnlyPainting(BuildContext context,String orderId,String newProductId,String newPainting,String franchiseId);
  Future<List<ReviewModel>> getReviews(BuildContext context,String id);
}
