import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/cart_model.dart';
import 'package:paint_lib/core/data/models/cart_order_model.dart';

abstract class CartRepository {
  Future<CartModel> fetchCart(BuildContext context,WidgetRef ref);
  Future<void> addToCart(BuildContext context, Map<String,dynamic> product);
  Future<void> removeCart(BuildContext context,WidgetRef ref,String id);
  Future<CartOrderModel?> orderDetailsFromCart(BuildContext context,String id);
  Future<void> placeOrderCart(BuildContext context,String id);
}
