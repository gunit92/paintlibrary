import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';

abstract class ProfileRepository{
  Future <FranchiseModel> fetchFranchiseProfile(BuildContext context,WidgetRef ref);
  Future <FranchiseModel?> fetchCustomerProfile(BuildContext context,WidgetRef ref);
  Future <FranchiseModel> fetchDeliveryProfile(BuildContext context,WidgetRef ref);
  Future<void> updateCustomer({
    required String firstName,
    required String lastName,
    required String address,
    required String location,
    required String mobNo,
    required BuildContext context,
    required WidgetRef ref,
  });
}