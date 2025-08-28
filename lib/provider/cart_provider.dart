import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/cart_model.dart';
import 'package:paint_lib/core/data/models/cart_order_model.dart';
import 'package:paint_lib/core/data/repositories/cart_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/cart_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final cartProvider = Provider<CartRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return CartRepositoryImpl(dio);
}); // Create a new instance of your repository

final cartStateProvider =
    StateNotifierProvider<CartNotifier, CartState>(
  (ref) => CartNotifier(
    ref.watch(cartProvider),
  ),
);

class CartState {
  final bool isLoading;
  final CartModel? cart;
  final CartOrderModel? cartOrderModel;
  final String? error;

  CartState({required this.isLoading, this.cart,this.cartOrderModel, this.error});

  CartState copyWith(
      {bool? isLoading, CartModel? cart,CartOrderModel? cartOrderModel, String? error}) {
    return CartState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      cart: cart ?? this.cart,
      cartOrderModel: cartOrderModel??this.cartOrderModel,
    );
  }
}

class CartNotifier extends StateNotifier<CartState> {
  final CartRepository _CartRepository;

  CartNotifier(this._CartRepository)
      : super(CartState(
          isLoading: true,
        ));

  Future<void> addCart(BuildContext context,Map<String,dynamic> data) async {
    state = state.copyWith(isLoading: true);

    try {
      log("Cart Not Added Yet ----->");
      final cart = await _CartRepository.addToCart(context,data);

      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchCart(
    BuildContext context,WidgetRef ref
  ) async {
    // state = state.copyWith(isLoading: false);

    // try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final cart = await _CartRepository.fetchCart(context,ref);
        state = state.copyWith(isLoading: false, cart: cart);
      });
    // } catch (e) {
    //   state = state.copyWith(isLoading: false, error: e.toString());
    // }
  }


  Future<void> removeCart(BuildContext context,WidgetRef ref,String id) async {
    state = state.copyWith(isLoading: true);
    try {
      await _CartRepository.removeCart(context,ref,id);

      final cart = await _CartRepository.fetchCart(context,ref);

        state = state.copyWith(isLoading: false, cart: cart);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> orderDetailsFromCart(BuildContext context,String id) async {
    // state = state.copyWith(isLoading: true);
    try {
      var orderDetails=await _CartRepository.orderDetailsFromCart(context,id);
      print('=----------------------fetch order Details---------');
      print(orderDetails!.orderTotal);
        state = state.copyWith(isLoading: false, cartOrderModel: orderDetails);
    } catch (e) {

      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
  Future<void> placeOrderCart(BuildContext context,String id) async {
    state = state.copyWith(isLoading: true);
    try {
      var orderDetails=await _CartRepository.placeOrderCart(context,id);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
