import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/delivery_more_details_model.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';

abstract class DeliveryRepository {
  Future<List<FranchiseModel>> fetchDeliveryBoy(BuildContext context);
  Future<void> toggleDelivery(BuildContext context, String id, int status);
  Future<List<FranchiseModel>> searchDeliveryBoy(BuildContext context, String name);
  Future<void> updateDeliveryBoy(
      String id,
      String newFirstName,
      String newLastName,
      // String newEmail,
      String newMobileNumber,
      String newAddress,
      String newLocation,
      BuildContext context,
      WidgetRef ref,
      );
  Future<DeliveryMoreDetailsModel?> fetchDeliveryMoreDetails(BuildContext context,String id);
  Future<String?> addDeliveryMoreDetails(BuildContext context, FormData form);
}
