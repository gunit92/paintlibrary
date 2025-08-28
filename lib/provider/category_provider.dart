import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/category_model.dart';

import '../../core/dio_client.dart';
import '../core/data/repositories/category_repository_impl.dart';
import '../core/domain/repositories/category_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final categoryProvider = Provider<CategoryRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return CategoryRepositoryImpl(dio);
}); // Create a new instance of your repository

final categoryStateProvider =
    StateNotifierProvider<CategoryNotifier, CategoryState>(
  (ref) => CategoryNotifier(
    ref.watch(categoryProvider),
  ),
);

class CategoryState {
  final bool isLoading;
  final List<CategoryModel>? category;
  final String? error;

  CategoryState({required this.isLoading, this.category, this.error});

  CategoryState copyWith(
      {bool? isLoading, List<CategoryModel>? category, String? error}) {
    return CategoryState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      category: category ?? this.category,
    );
  }
}

class CategoryNotifier extends StateNotifier<CategoryState> {
  final CategoryRepository _CategoryRepository;

  CategoryNotifier(this._CategoryRepository)
      : super(CategoryState(
          isLoading: true,
        ));

  Future<void> addCategory(
    String name,
    BuildContext context,
  ) async {
    state = state.copyWith(isLoading: true);

    try {
      log("Category Not Added Yet ----->");
      final user = await _CategoryRepository.addCategory(name, context);
      log("Category Getting Added  -----> $name");
      final category = await _CategoryRepository.fetchCategories(context);
      log("Category Added Successfully  -----> $name");
      state = state.copyWith(isLoading: false, category: category);
      Navigator.of(context).pop();
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchCategory(
    BuildContext context,
  ) async {
    // state = state.copyWith(isLoading: false);

    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final category = await _CategoryRepository.fetchCategories(context);
        state = state.copyWith(isLoading: false, category: category);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchActiveCategory(
      BuildContext context,
      ) async {
    // state = state.copyWith(isLoading: false);

    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final category = await _CategoryRepository.fetchActiveCategories(context);
        state = state.copyWith(isLoading: false, category: category);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> toggleCategoryStatus(String id, bool currentStatus,
      BuildContext context, WidgetRef ref) async {
    // state = state.copyWith(isLoading: true);

    try {
      // bool updatedStatus = currentStatus;
      // await Future.delayed(const Duration(seconds: 2));
      _CategoryRepository.toggleStatus(id, !currentStatus, context, ref);

      // while (updatedStatus == currentStatus) {
      //   await Future.delayed(const Duration(seconds: 1));
      // }
      //
      //   WidgetsBinding.instance.addPostFrameCallback((_) async {
      //     final category = await _CategoryRepository.fetchCategories(context);
      //     state = state.copyWith(isLoading: false, category: category);
      //   });

      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> updateCategory(
    String id,
    String newName,
    BuildContext context,
  ) async {
    state = state.copyWith(isLoading: true);
    try {
      await _CategoryRepository.updateCategory(id, newName, context);

      final category = await _CategoryRepository.fetchCategories(context);
      state = state.copyWith(isLoading: false, category: category);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> searchCategories(
    String name,
    BuildContext context,
  ) async {
    state = state.copyWith(isLoading: true);
    try {
      final category =
          await _CategoryRepository.searchCategories(name, context);
      print(category.length);
      // final searchedCategories =  await _CategoryRepository.fetchCategories(context);
      state = state.copyWith(isLoading: false, category: category);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
