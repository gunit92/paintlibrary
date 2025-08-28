import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';

abstract class FranchiseDeliveryBoyRepository{
  Future<List<FranchiseModel>>fetchFranchiseDeliveryBoy(BuildContext context,WidgetRef ref);
  Future<List<FranchiseModel>>fetchDeliveryBoyByFranchise(BuildContext context,WidgetRef ref,String id);
  Future<List<FranchiseModel>> searchDeliveryBoy(BuildContext context, String name,WidgetRef ref);
  Future<void> toggleDeliveryBoy(BuildContext context, String id, int status);
  Future<void> scanQrCode(
      BuildContext context,
      WidgetRef ref,
      String orderId,
      String deliveryBoyId,
      String paintingId,
      String qrCode
      );
  Future<void> postOtpVerify(BuildContext context,WidgetRef ref,String id,String otp);

}