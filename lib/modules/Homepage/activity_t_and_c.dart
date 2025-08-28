import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../router/admin_routes.dart';
import '../../utils/constants/custom_assets.dart';
import '../../utils/constants/font_size.dart';
import '../../utils/constants/text_styles.dart';


class ActivityTAndC extends HookConsumerWidget {
  const ActivityTAndC({super.key});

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

              // : null,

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
                  "Terms & Conditions",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: KConstantColors.blackColor,
                  ),
                ),
                const SizedBox(height: 16),
                _buildSectionTitle("Introduction"),
                _buildParagraph(
                    "Welcome to Paintlib. By accessing or using our services, including our website, mobile application, and any other platforms we operate, you agree to comply with and be bound by the following Terms and Conditions. Please read them carefully."),
                const SizedBox(height: 16),
                _buildSectionTitle("Definitions"),
                _buildBulletPoint('"Company" refers to Paintlib.'),
                _buildBulletPoint(
                    '"Customer" refers to any individual or entity renting artwork from Paintlib.'),
                _buildBulletPoint(
                    '"Franchise Owner" refers to authorized partners operating under the Paintlib brand.'),
                _buildBulletPoint(
                    '"Delivery Personnel" refers to individuals responsible for delivering and collecting artwork authorised by the Company.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Account Registration"),
                _buildBulletPoint(
                    'Customers must create an account and subscribe to Paintlib by appropriate process to rent out the artwork.'),
                _buildBulletPoint(
                    'Accurate, complete & True information is required during registration process, incorrect/ fake information shall lead to the termination of the subscription and forfeiting of the paid charges including security deposit.'),
                _buildBulletPoint(
                    'Customers are responsible for maintaining the confidentiality of their account credentials.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Rental Process"),
                _buildBulletPoint(
                    'Customers select artwork, add it to their cart, and pay the monthly rental fee.'),
                _buildBulletPoint(
                    'Customers are entitled to select/ choose the artwork from their authorised Franchisee/ Paintlib outlet only.'),
                _buildBulletPoint(
                    'A refundable deposit is required, the amount of which will be specified during the rental process.'),
                _buildBulletPoint(
                    'The Franchise Owner processes the order, and Delivery Personnel deliver the artwork to the customer\'s registered address only.'),
                _buildBulletPoint(
                    'The artwork shall be collected/ returned from the customer after the completion of the rental period of that artwork usually it is a Month period.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Rental Period and Renewals"),
                _buildBulletPoint(
                    'The standard rental period is one month, starting from the delivery date.'),
                _buildBulletPoint(
                    'Customers may renew the rental or select new artwork for subsequent months.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Customer Obligations"),
                _buildBulletPoint(
                    'Customers must handle the artwork with care and avoid any damage.'),
                _buildBulletPoint(
                    'Artwork must not be altered, reproduced, or used for commercial purposes without permission.'),
                _buildBulletPoint(
                    'Artwork is not allowed to shift / transfer from the place of the subscribers registered address mentioned at the time of subscription.'),
                _buildBulletPoint(
                    'Customer is not entitled or authorised to sublet OR rent further to anyone in any manner.'),
                _buildBulletPoint(
                    'All artwork are property of the Paintlib, and the ownership of the paintings is always lies with Paintlib & all the time.'),
                _buildBulletPoint(
                    'Only rental rights for that specific period is transferred to customer.'),
                _buildBulletPoint(
                    'Customers must ensure the artwork is available for collection at the end of the rental period.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Damages and Loss"),
                _buildBulletPoint(
                    'Customers are responsible for any damage or loss of the artwork during the rental period.'),
                _buildBulletPoint(
                    'Repair or replacement costs shall be deducted from the security deposit or charged separately if they exceed the deposit amount as per the terms & conditions framed at the time of the subscription & mentioned at the time of subscription.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Termination"),
                _buildBulletPoint(
                    'Paintlib reserves the right to terminate or suspend accounts for violations of these Terms and Conditions.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Governing Law"),
                _buildBulletPoint(
                    'These Terms and Conditions are governed by the laws of India. Any disputes will be subject to the exclusive jurisdiction of the courts in Pune, Maharashtra.'),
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

  Widget _buildParagraph(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.black87,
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
