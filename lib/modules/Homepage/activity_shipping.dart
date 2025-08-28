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


class ActivityShipping extends HookConsumerWidget {
  const ActivityShipping({super.key});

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
                  "Shipping & Packaging Policy",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: KConstantColors.blackColor,
                  ),
                ),
                const SizedBox(height: 16),
                _buildSectionTitle("Delivery Services"),
                _buildBulletPoint(
                    'Paintlib offers delivery services through our Delivery Personnel.'),
                _buildBulletPoint(
                    'Delivery is available within the operational areas of our Franchise Owners.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Shipping Fees"),
                _buildBulletPoint(
                    'First delivery & shipping each month is free & non chargeable. But in case of repeat trip for delivery & fixing of the paintings Shipping/delivery charges are minimum Rs. 50 per trip within 2 Km of radius of Franchise location OR 50 Rs + 50 Rs per extra km beyond 2 km.'),
                _buildBulletPoint(
                    'If customer changes/ shifts his address of delivery post subscription additional delivery charges may apply depending upon the additional distance for monthly delivery of the paintings.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Framing & Packaging"),
                _buildBulletPoint(
                    'Customers are advised to retain and not to modify the framing of the paintings.'),
                _buildBulletPoint(
                    'Artwork is securely packaged to prevent damage during transit.'),
                _buildBulletPoint(
                    'Customers are advised to retain the original packaging for return purposes.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Delivery Timeframe"),
                _buildBulletPoint(
                    'Delivery for the said month shall be typically completed within 1st to 10th of that month provided the customer has booked/ reserved the said available paintings through web/ mobile app.'),
                _buildBulletPoint(
                    'Customers will be notified for delivery and of delays if any.'),
                _buildBulletPoint(
                    'No charges/ penalties are applicable on Franchisee/ Paintlib for any delayed delivery/ exchange of paintings to any customers.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Customer Responsibilities"),
                _buildBulletPoint(
                    'Customers must provide accurate delivery information and be available to receive the artwork on specified date & time every month.'),
                _buildBulletPoint(
                    'Art work shall not be delivered in absence of any authorised & responsible person from the family at the time of delivery.'),
                _buildBulletPoint(
                    'Any changes to delivery details should be communicated promptly.'),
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
