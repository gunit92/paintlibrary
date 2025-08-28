import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/wishlist_model.dart';

abstract class WishlistRepository {
  Future<List<WishListModel>> fetchWishlist(BuildContext context,WidgetRef ref);
  Future<void> addWishlist(BuildContext context, Map<String,dynamic> product);
  Future<void> removeWishlist(BuildContext context,WidgetRef ref,String id);
}
