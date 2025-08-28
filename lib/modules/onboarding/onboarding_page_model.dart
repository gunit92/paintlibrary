// lib/models/onboarding_page_model.dart
import 'package:flutter/material.dart';

class OnboardingPageModel {
  final String title;
  final String description;
  final String imagePath;
  final String buttonText;
  final IconData icon; // Fallback icon if image not available

  const OnboardingPageModel({
    required this.title,
    required this.description,
    required this.imagePath,
    required this.buttonText,
    required this.icon,
  });

  // Static method to get all onboarding pages
  static List<OnboardingPageModel> getPages() {
    return [
      const OnboardingPageModel(
        title: "Browse Premium Paints",
        description: "Discover a wide range of high-quality paints from top brands. Find the perfect color and finish for your project.",
        imagePath: "assets/images/paint_browse.png",
        buttonText: "Next",
        icon: Icons.palette,
      ),
      const OnboardingPageModel(
        title: "Rent by Days or Hours",
        description: "Flexible rental options to fit your timeline. Pay only for what you need, whether it's a quick touch-up or major renovation.",
        imagePath: "assets/images/paint_rental.png",
        buttonText: "Next",
        icon: Icons.access_time,
      ),
      const OnboardingPageModel(
        title: "Professional Delivery",
        description: "Get your paint supplies delivered to your doorstep. Professional equipment and tools included with every rental.",
        imagePath: "assets/images/paint_delivery.png",
        buttonText: "Get Started",
        icon: Icons.local_shipping,
      ),
    ];
  }
}