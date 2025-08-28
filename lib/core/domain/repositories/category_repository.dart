import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/category_model.dart';

abstract class CategoryRepository {
  Future<void> addCategory(String name, BuildContext context);
  Future<List<CategoryModel>> fetchCategories(BuildContext context);
  Future<List<CategoryModel>> fetchActiveCategories(BuildContext context);
  Future<void> updateCategory(String id, String newName, BuildContext context);
  Future<void> toggleStatus(
      String id, bool status, BuildContext context, WidgetRef ref);
  Future<List<CategoryModel>> searchCategories(String name, BuildContext context);
}