import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';

abstract class FranchiseCustomerRepository{
  Future<List<FranchiseModel>>fetchFranchiseCustomer(BuildContext context,WidgetRef ref);
  Future<List<FranchiseModel>> searchCustomer(BuildContext context, String name, WidgetRef ref);
  Future<void> toggleCustomer(BuildContext context, String id, int status);
}