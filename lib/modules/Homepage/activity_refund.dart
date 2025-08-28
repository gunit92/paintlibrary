import 'dart:io'; // for Platform check
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart'; // for goNamed navigation
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../router/admin_routes.dart';
import '../../utils/constants/custom_assets.dart';
import '../../utils/constants/font_size.dart';
import '../../utils/constants/text_styles.dart';
 // your admin route constants

class ActivityRefund extends HookConsumerWidget {
  const ActivityRefund({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return WillPopScope(
      onWillPop: () async {
        if (Platform.isAndroid || Platform.isIOS) {
          context.goNamed(AppRouteAdmin.homepage.name);
          return false;
        }
        return true;
      },
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: AppBar(
            backgroundColor: KConstantColors.primaryColor.withOpacity(0.4),
            toolbarHeight: 100,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () {
                context.goNamed(AppRouteAdmin.homepage.name);
              },
            ),

            title: Text(
              "PaintLib",
              style: KCustomTextStyle.kBold(
                  context, FontSize.kNormal18, KConstantColors.blackColor),
            ),
            centerTitle: false,
          ),
        ),
        backgroundColor: KConstantColors.backgroundColor,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Refund & Cancellation Policy",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: KConstantColors.blackColor,
                  ),
                ),
                const SizedBox(height: 16),
                _buildSectionTitle("Cancellations"),
                _buildBulletPoint(
                    'Customers may cancel orders within 27th day of current month for the subjected delivery in next month and he can reorder/ change the order before 11:59 Pm of 27th day of current month for the next month.'),
                _buildBulletPoint(
                    'Cancellations after 27th day of the current month shall not be applicable for any change or cancellation fee.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Returns"),
                _buildBulletPoint(
                    'Returns of the said paintings must be initiated within said 1st to 10th days of every month decided by the franchisee/ Paintlib for delivery.'),
                _buildBulletPoint(
                    'Artwork must be returned in its original condition and packaging.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Refunds"),
                _buildBulletPoint(
                    'Refunds for deposits and rental fees if applicable are processed within 15 business days of the completion of the current month of rental and OR 15 days after the artwork is returned and inspected as ok.'),
                _buildBulletPoint(
                    'Refunds are issued to the original payment method.'),
                _buildBulletPoint(
                    'Refund are subject to penalty/ fines for the damage of the paintings if applicable.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Damaged or Lost Artwork"),
                _buildBulletPoint(
                    'In cases of damage or loss, repair or replacement costs will be deducted from the deposit or charged separately if they exceed the deposit amount.'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: KConstantColors.blackColor,
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, bottom: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "• ",
            style: TextStyle(
              fontSize: 16,
              color: Colors.black87,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
