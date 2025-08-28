import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/more_details_model.dart';

abstract class FranchiseRepository {
  Future<List<FranchiseModel>> fetchFranchise(BuildContext context);
  Future<List<FranchiseModel>> fetchActiveFranchise(BuildContext context);
  Future<void> toggleFranchise(BuildContext context, String id, int status);
  Future<void> updateFranchise(
    String id,
    String newFirstName,
    String newLastName,
    String newEmail,
    String newMobileNumber,
    String newAddress,
    String newLocation,
    BuildContext context,
    WidgetRef ref,
  );
  Future<List<FranchiseModel>> searchFranchise(BuildContext context, String name);
  Future<MoreDetailsModel?> fetchFranchiseMoreDetails(BuildContext context,String id);
  Future<void> addFranchiseMoreDetails(
      BuildContext context,
      String id,
      MoreDetailsModel moreDetailsModel
      );
}
