import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/orders_model.dart';
import 'package:paint_lib/core/data/models/wrapper/orders_details_model.dart';

abstract class OrdersRepository {
  Future<List<OrdersModel>> fetchOrders(BuildContext context);
  Future<List<OrdersModel>> fetchReturnedOrders(BuildContext context);
  Future<List<OrdersModel>> myOrders(BuildContext context,WidgetRef ref) ;
  Future<List<OrdersModel>> fetchFranchiseOrders(BuildContext context,WidgetRef ref);
  Future<List<OrdersModel>> fetchFranchiseReturnedOrders(BuildContext context,WidgetRef ref);
  Future<List<OrdersModel>> fetchDeliveryReturnedOrders(BuildContext context,WidgetRef ref);
  Future<List<OrdersModel>> fetchDeliveryDeliveredOrders(BuildContext context,WidgetRef ref);
  Future<List<OrdersModel>> fetchDeliveryOrders(BuildContext context,WidgetRef ref);
  Future<void> toggleOrders(BuildContext context,String id, bool status);
  Future<void> submitDeliveryBoy(BuildContext context,String franchiseId,String delivery_id,String orderId,String pickup_location);
  Future<OrdersDetailsModel?> getSingleOrderDetails(BuildContext context,String id,String productId,String quantity,String rentalPeriod,String bookingDate);
  Future<void> placeSingleOrder(BuildContext context,String id,String productId,String quantity,String rentalPeriod,String bookingDate);
  Future<void> postRating(BuildContext context,String productId,int rating,String review,WidgetRef ref);
}