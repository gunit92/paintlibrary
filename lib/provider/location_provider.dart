import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/core/data/repositories/location_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/location_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final locationProvider = Provider<LocationRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return LocationRepositoryImpl(dio);
}); // Create a new instance of your repository

final locationStateProvider =
    StateNotifierProvider<LocationNotifier, LocationState>(
  (ref) => LocationNotifier(
      ref.watch(locationProvider)), // Initialize with the repository
);

class LocationState {
  final bool isLoading;
  final LocationModel? location;
  final List<LocationModel>? locationList;
  final String? error;

  LocationState(
      {required this.isLoading, this.location, this.locationList, this.error});

  LocationState copyWith(
      {bool? isLoading,
      LocationModel? location,
      List<LocationModel>? locationList,
      String? error}) {
    return LocationState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      location: location ?? this.location,
      locationList: locationList ?? this.locationList,
    );
  }
}

class LocationNotifier extends StateNotifier<LocationState> {
  final LocationRepository _LocationRepository;

  LocationNotifier(this._LocationRepository)
      : super(LocationState(
          isLoading: true,
        ));

  Future<void> updateLocation(
    String id,
    LocationModel location,
    BuildContext context,
  ) async {
    state = state.copyWith(isLoading: true);
    try {
      await _LocationRepository.updateLocation(id, location, context);
      final locationz = await _LocationRepository.getAllLocation(context);
      state = state.copyWith(isLoading: false, locationList: locationz);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addLocation(
    LocationModel location,
    BuildContext context,
  ) async {
    state = state.copyWith(isLoading: true);

    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final response =
            await _LocationRepository.addLocation(location, context);
        state = state.copyWith(isLoading: false);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getActiveLocation(
    BuildContext context,
  ) async {
    // state = state.copyWith(isLoading: true);

    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final response = await _LocationRepository.getActiveLocation(context);
        state = state.copyWith(isLoading: false, locationList: response);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> getAllLocation(
    BuildContext context,
  ) async {
    // state = state.copyWith(isLoading: true);

    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final response = await _LocationRepository.getAllLocation(context);
        state = state.copyWith(isLoading: false, locationList: response);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> toggleLocationStatus(
    String id,
    bool currentStatus,
    BuildContext context,
  ) async {
    // state = state.copyWith(isLoading: true);

    try {
      // bool updatedStatus = currentStatus;
      // await Future.delayed(const Duration(seconds: 2));
      _LocationRepository.toggleStatus(id, !currentStatus, context);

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

  Future<void> searchLocation(
    String loc,
    BuildContext context,
  ) async {
    state = state.copyWith(isLoading: true);
    try {
      final location = await _LocationRepository.searchLocation(loc, context);
      // log("${location.length}");
      state = state.copyWith(isLoading: false, locationList: location);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
