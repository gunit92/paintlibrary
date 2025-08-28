import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/wishlist_model.dart';
import 'package:paint_lib/core/data/repositories/wishlist_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/wishlisht_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final wishlistProvider = Provider<WishlistRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return WishlistRepositoryImpl(dio);
}); // Create a new instance of your repository

final wishlistStateProvider =
    StateNotifierProvider<WishlistNotifier, WishlistState>(
  (ref) => WishlistNotifier(
    ref.watch(wishlistProvider),
  ),
);

class WishlistState {
  final bool isLoading;
  final List<WishListModel>? wishlist;
  final String? error;

  WishlistState({required this.isLoading, this.wishlist, this.error});

  WishlistState copyWith(
      {bool? isLoading, List<WishListModel>? wishlist, String? error}) {
    return WishlistState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      wishlist: wishlist ?? this.wishlist,
    );
  }
}

class WishlistNotifier extends StateNotifier<WishlistState> {
  final WishlistRepository _WishlistRepository;

  WishlistNotifier(this._WishlistRepository)
      : super(WishlistState(
          isLoading: true,
        ));

  Future<void> addWishlist(BuildContext context,Map<String,dynamic> data) async {
    state = state.copyWith(isLoading: true);

    try {
      log("Wishlist Not Added Yet ----->");
      final wishlist = await _WishlistRepository.addWishlist(context,data);

      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchWishlist(
    BuildContext context,WidgetRef ref
  ) async {
    // state = state.copyWith(isLoading: false);

    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final wishlist = await _WishlistRepository.fetchWishlist(context,ref);
        state = state.copyWith(isLoading: false, wishlist: wishlist);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }


  Future<void> removeWishlist(BuildContext context,WidgetRef ref,String id) async {
    state = state.copyWith(isLoading: true);
    try {
      await _WishlistRepository.removeWishlist(context,ref,id);

      final wishlist = await _WishlistRepository.fetchWishlist(context,ref);

        state = state.copyWith(isLoading: false, wishlist: wishlist);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
