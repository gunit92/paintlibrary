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

class ActivityPaymentPolicy extends HookConsumerWidget {
  const ActivityPaymentPolicy({super.key});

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
                  "Payment Policy",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: KConstantColors.blackColor,
                  ),
                ),
                const SizedBox(height: 16),
                _buildSectionTitle("Payment Methods"),
                _buildBulletPoint(
                    'Paintlib accepts various payment methods, including credit/debit cards and digital wallets.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Billing"),
                _buildBulletPoint(
                    'Subscription Rental fees and security deposits are billed at the time of commencement of subscription.'),
                _buildBulletPoint(
                    'Orders shall be booked and delivered only if customers has paid in advance for the rental of the said month.'),
                _buildBulletPoint(
                    'Monthly rental fees are billed in advance as Quarterly/ Six Monthly / Yearly method.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Late Payments"),
                _buildBulletPoint(
                    'Late payments may result in additional charges or suspension of services.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Payment Security"),
                _buildBulletPoint(
                    'All payment transactions are encrypted and processed securely.'),
                const SizedBox(height: 32),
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
