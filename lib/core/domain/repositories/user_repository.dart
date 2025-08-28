import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/user_model.dart';

abstract class UserRepository {
  // Future<List<User>> getUsers();
  Future<void> adminLogin(
      String email, String otp, BuildContext context, WidgetRef ref);
  Future<void> franchiseLogin(
      String email, String otp, BuildContext context, WidgetRef ref);
  Future<void> deliveryLogin(
      String email, String otp, BuildContext context, WidgetRef ref);
  Future<void> customerLogin(
      String email, String otp, BuildContext context, WidgetRef ref);
  Future<void> verifyOTP(String phoneNumber, String otp, String type,
      BuildContext context, WidgetRef ref);
  Future<void> franchiseCompleteProfile(String id, UserModel userModel,
      String type, BuildContext context, WidgetRef ref);
  Future<void> deliveryCompleteProfile(String id, UserModel userModel,
      String type, BuildContext context, WidgetRef ref);
  Future<void> customerCompleteProfile(String id, UserModel userModel,
      String type, BuildContext context, WidgetRef ref);
  Future<void> uploadCustomerAadharCard(
      String id, PlatformFile file, BuildContext context, WidgetRef ref);
  Future<void> uploadFranchiseAadharCard(
      String id, PlatformFile file, BuildContext context, WidgetRef ref);
  Future<void> uploadDeliveryAadharCard(
      String id, PlatformFile file, BuildContext context, WidgetRef ref);
  // Future<User> updateUser(User user);
  // Future<void> deleteUser(String id);
}
