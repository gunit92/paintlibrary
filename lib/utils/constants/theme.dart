// 200: Light. 300: Book. 400: Regular, Normal, Plain, Roman, Standard. 500: Medium.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:paint_lib/utils/constants/fonts.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';

import 'colors.dart';

class KLightStyle {
  static ThemeData themeData(int index, BuildContext context) {
    switch (index) {
      case 2:
        return setOtherTheme(
            context: context, mColor: Colors.amber, color: Colors.amber);
      case 3:
        return setOtherTheme(
            context: context, mColor: Colors.green, color: Colors.greenAccent);
      case 4:
        return setOtherTheme(
            context: context, mColor: Colors.blue, color: Colors.blueAccent);
      case 5:
        return setOtherTheme(
            context: context,
            mColor: Colors.yellow,
            color: Colors.yellowAccent);
      case 6:
        return setOtherTheme(
            context: context,
            mColor: Colors.deepPurple,
            color: Colors.deepPurpleAccent);
      default:
        return setOtherTheme(
            context: context, mColor: Colors.amber, color: Colors.amber);
    }
  }

  static ThemeData setOtherTheme(
      {required BuildContext context,
      required MaterialColor mColor,
      required Color color}) {
    return ThemeData(
      primaryColor: mColor,
      indicatorColor: mColor,
      hintColor: mColor.shade200,
      highlightColor: Colors.grey.shade200,
      focusColor: color,
      disabledColor: Colors.grey.shade300,
      cardColor: Colors.grey.shade100,
      brightness: Brightness.light,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: KConstantColors.blackColor,
          backgroundColor: KConstantColors.primaryColor, // Change the background color as needed
          textStyle: const TextStyle(
              fontSize: 14,
              fontFamily: KConstantFonts.NunitoRegular,
              fontWeight: FontWeight.w700,
              color: Colors.white), // Change text style as needed
          padding: const EdgeInsets.symmetric(
              vertical: 10, horizontal: 40), // Adjust padding as needed
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(10), // Adjust border radius as needed
          ),
          // You can add more customization here as needed
        ),
      ),
      buttonTheme: Theme.of(context)
          .buttonTheme
          .copyWith(colorScheme: const ColorScheme.light()),
      appBarTheme: AppBarTheme(
          backgroundColor: mColor,
          elevation: 0,
          systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarIconBrightness: Brightness.dark,
              statusBarColor: Colors.transparent)),
      inputDecorationTheme: InputDecorationTheme(
        contentPadding: const EdgeInsets.symmetric(vertical: 2, horizontal: 12),
        filled: true,
        fillColor: Colors
            .white, // Set the background color for filled TextField to white
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
              color: KConstantColors.grey, width: 2), // Border color set to red
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
              color: KConstantColors.grey,
              width: 2), // Focused border color set to red
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
              color: Colors.red, width: 1), // Focused border color set to red
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
              color: KConstantColors.grey), // Focused border color set to red
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
              color: KConstantColors.grey), // Focused border color set to red
        ),
        hintStyle: const TextStyle(
          fontSize: 14,
          color: KConstantColors.textGrey,
        ),
        errorStyle: const TextStyle(
          fontSize: 14,
          color: Colors.red,
        ),
      ),
      radioTheme: RadioThemeData(
        visualDensity: VisualDensity.compact, // Compact layout
        fillColor: MaterialStateProperty.resolveWith<Color?>(
          (Set<MaterialState> states) {
            if (states.contains(MaterialState.selected)) {
              return mColor; // Set fill color to grey when selected
            }
            return Colors.grey; // Set fill color to transparent when unselected
          },
        ),
      ),
      textTheme: KCustomTextStyle.textTheme(context),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedItemColor: KConstantColors.blackColor,
        unselectedItemColor: KConstantColors.grey,
        selectedIconTheme: const IconThemeData(size: 24),
        unselectedIconTheme: const IconThemeData(size: 24),
        selectedLabelStyle: KCustomTextStyle.kMedium(
          context,
          12,
        ),
        unselectedLabelStyle: KCustomTextStyle.kMedium(
          context,
          12,
        ),
      ),
      colorScheme: ColorScheme.fromSwatch(primarySwatch: mColor)
          .copyWith(background: Colors.white)
          .copyWith(error: mColor.shade500),
    );
  }
}
