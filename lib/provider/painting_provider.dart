import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/add_painting_model.dart';
import 'package:paint_lib/core/data/repositories/add_painting_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/add_painting_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final paintingProvider = Provider<AddPaintingRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return AddPaintingRepositoryImpl(dio);
});

final paintingStateProvider =
    StateNotifierProvider<PaintingNotifier, PaintingState>(
  (ref) => PaintingNotifier(
    ref.watch(paintingProvider),
  ),
);

class PaintingState {
  final bool isLoading;
  final List<PaintingModel>? paintings;
  final String? error;

  PaintingState({required this.isLoading, this.paintings, this.error});
  PaintingState copyWith(
      {bool? isLoading, List<PaintingModel>? paintings, String? error}) {
    return PaintingState(
        isLoading: isLoading ?? this.isLoading,
        error: error ?? this.error,
        paintings: paintings ?? this.paintings);
  }
}

class PaintingNotifier extends StateNotifier<PaintingState> {
  final AddPaintingRepository _addPaintingRepository;
  PaintingNotifier(this._addPaintingRepository)
      : super(PaintingState(isLoading: true));

  Future<PaintingModel?> addPaintings(
      FormData paintingModel,
    BuildContext context,
  ) async {
    print(paintingModel);
    print(paintingModel.files);
    print(paintingModel.fields);
    print(paintingModel.toString());
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Convert the painting model to FormData

      final response =
          await _addPaintingRepository.addPaintings(context, paintingModel);
      state = state.copyWith(isLoading: false, error: null,);
      return response;
    } catch (e) {
      final errorMessage = 'Failed to add painting: $e';
      state = state.copyWith(isLoading: false, error: errorMessage);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage)),
      );
    }
    return null;
  }

  Future<PaintingModel?> updatePaintings(
      BuildContext context,
      WidgetRef ref,
      String paintingCode,
      String productId,
      String damageStatus,
      String franchiseOwner,
      String paintingSet,
      int status,
      String id
      ) async {
    // print(paintingModel);
    // print(paintingModel.files);
    // print(paintingModel.fields);
    // print(paintingModel.toString());
    state = state.copyWith(isLoading: true, error: null);

    try {
      final response =
      await _addPaintingRepository.updatePaintings(context, ref,paintingCode, productId, damageStatus, franchiseOwner, paintingSet,status,id);
      state = state.copyWith(isLoading: false, error: null,);
      return response;
    } catch (e) {
      final errorMessage = 'Failed to add painting: $e';
      state = state.copyWith(isLoading: false, error: errorMessage);
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text(errorMessage)),
      // );
    }
    return null;
  }

  Future<void> fetchPaintings(BuildContext context,String id) async {
    try {
      print("Fetching products...");

      final paintings = await _addPaintingRepository.fetchPaintings(context,id);

      print("Products fetched successfully: ${paintings.length}");

      state = state.copyWith(isLoading: false, paintings: paintings);
    } catch (e) {
      print("Error while fetching products: $e");

      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchPaintingsForReplacement(BuildContext context,String productId,String franchiseId,DateTime date) async {
    try {
      print("Fetching products...");

      final paintings = await _addPaintingRepository.fetchPaintingsForReplacement(context,productId,franchiseId,date);

      print("Products fetched successfully: ${paintings.length}");

      state = state.copyWith(isLoading: false, paintings: paintings);
    } catch (e) {
      print("Error while fetching products: $e");

      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchFranchisePaintings(BuildContext context,WidgetRef ref,String productId) async {
    try {
      print("Fetching products...");

      final paintings = await _addPaintingRepository.fetchFranchisePaintings(context,ref,productId);

      print("Products fetched successfully: ${paintings.length}");

      state = state.copyWith(isLoading: false, paintings: paintings);
    } catch (e) {
      print("Error while fetching products: $e");

      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  // Future<FormData> _convertPaintingToFormData(
  //     PaintingModel paintingModel) async {
  //   return FormData.fromMap({
  //     'paintingId': paintingModel.paintingId ?? "NA",
  //     'damageStatus': paintingModel.damageStatus ?? "NA",
  //     'barcodeImage': paintingModel.barcodeImage ?? "NA",
  //     'franchiseOwner': paintingModel.franchiseOwner ?? "NA"
  //   });
  // }
}
