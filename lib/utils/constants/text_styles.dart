import 'package:flutter/material.dart';
import 'fonts.dart';
import 'colors.dart';

class KCustomTextStyle {
  static kBold(BuildContext context, double fontSize,
      [Color? color, bool needItalics = false, FontWeight? fontWeight,double? height ]) {
    return TextStyle(
        fontFamily: KConstantFonts.NunitoBold,
        fontSize: fontSize,
        fontStyle: needItalics ? FontStyle.italic : FontStyle.normal,
        fontWeight: fontWeight ?? FontWeight.w700,
        height: height,
        color: color ?? KConstantColors.bgColor);
  }

  static kBoldItalic(BuildContext context, double fontSize,
      [Color? color, bool needItalics = false, FontWeight? fontWeight]) {
    return TextStyle(
        fontFamily: KConstantFonts.NunitoBoldItalic,
        fontSize: fontSize,
        fontStyle: needItalics ? FontStyle.italic : FontStyle.normal,
        fontWeight: fontWeight ?? FontWeight.bold,
        color: color ?? KConstantColors.bgColor);
  }

  static kRegular(BuildContext context, double fontSize,
      [Color? color,
        bool needItalics = false,
        FontWeight? fontWeight,
        bool needUnderline = false]) {
    return TextStyle(
        decoration: needUnderline ? TextDecoration.underline : null,
        fontFamily: KConstantFonts.NunitoRegular,
        fontSize: fontSize,
        fontStyle: needItalics ? FontStyle.italic : FontStyle.normal,
        color: color??KConstantColors.bgColor);
  }

  static kLight(BuildContext context, double fontSize,
      [Color? color, bool needItalics = false, FontWeight? fontWeight]) {
    return TextStyle(
        fontFamily: KConstantFonts.NunitoLight,
        fontSize: fontSize,
        fontStyle: needItalics ? FontStyle.italic : FontStyle.normal,
        color: color ?? KConstantColors.bgColor);
  }

  static kSemiBold(BuildContext context, double fontSize,
      [Color? color,
        bool needItalics = false,
        FontWeight? fontWeight,
        bool needUnderline = false]) {
    return TextStyle(
        decoration: needUnderline ? TextDecoration.underline : null,
        fontFamily: KConstantFonts.NunitoSemiBold,
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        fontStyle: needItalics ? FontStyle.italic : FontStyle.normal,
        color: color??KConstantColors.bgColor);
  }

  static kMedium(BuildContext context, double fontSize,
      [Color? color, bool isItalic = false, FontWeight? fontWeight]) {
    return TextStyle(
        fontWeight: fontWeight??FontWeight.w500,
        fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
        fontFamily: KConstantFonts.NunitoRegular,
        fontSize: fontSize,
        color: color ?? KConstantColors.bgColor);
  }

  static TextTheme textTheme(BuildContext context) {
    return TextTheme(
      displayLarge: kBold(context, 62, KConstantColors.bgColor, false, FontWeight.w700),
      displayMedium: kBold(context, 25),
      displaySmall: kBold(context, 16),
      headlineMedium: kBold(context, 18),
      headlineSmall: kBold(context, 14),
      bodyLarge: kMedium(context, 16,KConstantColors.textGrey,false,FontWeight.w400),
      bodyMedium: kMedium(context, 13),
      titleMedium: kRegular(context, 12, KConstantColors.bgColor),
      titleSmall: kRegular(context, 10, KConstantColors.bgColor),
    );
  }

}
