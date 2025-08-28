import 'dart:io'; // For platform detection
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart'; // For goNamed navigation
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:responsive_framework/responsive_framework.dart';


import '../../router/admin_routes.dart'; // Ensure this is your route file

class ActivityPrivacyPolicy extends HookConsumerWidget {
  const ActivityPrivacyPolicy({super.key});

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
                _buildPageTitle(),
                const SizedBox(height: 16),
                _buildSectionTitle("What information does Paintlib collect?"),
                _buildParagraph(
                    'When you shop on our site, we collect personal information from you such as your name, e-mail address, billing address, shipping address, telephone number and product selections so that you can order products from us. We may also collect IP address, domain types (e.g. .com or .org, etc.), your browser type, the country, state and the pages of our site and the length of time of your visit during your visit.'),
                const SizedBox(height: 16),
                _buildSectionTitle("What do we use your information for?"),
                _buildBulletPoint(
                    'To personalize your experience (your information helps us to better respond to your individual needs).'),
                _buildBulletPoint(
                    'To improve our website (we continually strive to improve our website offerings based on the information and feedback we receive from you).'),
                _buildBulletPoint(
                    'To process transactions. Your information, whether public or private, will not be sold, exchanged, transferred, or given to any other company for any reason whatsoever, without your consent, other than for the express purpose of delivering the purchased product or service requested.'),
                _buildBulletPoint(
                    'To send periodic emails. The email address you provide for order processing may be used to send you information and updates pertaining to your order, in addition to receiving occasional company news, updates, related product or service information, etc.'),
                const SizedBox(height: 16),
                _buildSectionTitle("How do we protect your information?"),
                _buildParagraph(
                    'We implement a variety of security measures to maintain the safety of your personal information when you place an order. After a transaction, your private information (credit cards, bank account details, financials, etc.) will not be stored on our servers.'),
                const SizedBox(height: 16),
                _buildSectionTitle(
                    "Do we disclose any information to outside parties?"),
                _buildParagraph(
                    'We do not sell, trade, or otherwise transfer to outside parties your personally identifiable information. Occasionally, at our discretion, we may include or offer third party products or services on our website. These third party sites have separate and independent privacy policies. We, therefore, have no responsibility or liability for the content and activities of these linked sites. Nonetheless, we seek to protect the integrity of our site and welcome any feedback about these sites.'),
                const SizedBox(height: 16),
                _buildSectionTitle("IP addresses and cookies"),
                _buildParagraph(
                    'We may collect statistical data about our users’ browsing actions and patterns which does not identify any individual, and we may also obtain information about your general internet usage by using a cookie file which is stored on the hard drive of your computer. Cookies contain information that is transferred to your computer’s hard drive. They help us to improve our site and to deliver a better and more personalized customer service for the future. You may refuse to accept cookies by activating the setting on your browser which allows you to refuse the setting of cookies or you can select the ‘opt-out’ at the download request page if provided by us. We use Google Analytics to verify our site performance and to analyze visitors’ behavior and patterns to improve our site content and presentation. At any point, no personally identifiable information is captured.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Changes to our Privacy Policy"),
                _buildParagraph(
                    'If we decide to change our privacy policy, we will post those changes on this page. Please do not hesitate to contact us directly if you have any issues or questions regarding our Privacy Policy.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Your Consent"),
                _buildParagraph(
                    'By using our site, you consent to our website\'s privacy policy.'),
                const SizedBox(height: 16),
                _buildSectionTitle("Customer Rights"),
                _buildBulletPoint(
                    'Customers may access, correct, or request deletion of their personal information by contacting on info@paintlib.in.'),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPageTitle() {
    return Text(
      "Privacy Policy",
      style: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: KConstantColors.blackColor,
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
