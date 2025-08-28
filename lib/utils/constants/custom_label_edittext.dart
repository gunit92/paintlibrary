import 'package:flutter/material.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';

import 'colors.dart';
import 'font_size.dart';

class CustomLabelEdit extends StatelessWidget {
  final String label;
  final Color? backgroundColor;
  final Color? iconColor;
  final double? width;
  final double? height;
  final double? radius;
  final Color? textColor;
  final IconData? iconData;
  final double? kFontSize;
  const CustomLabelEdit(
      {super.key,
        this.radius,
        this.iconData,
        this.kFontSize,
        this.textColor,
        this.backgroundColor,
        required this.label,
        this.iconColor,
        this.height,
        this.width});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(label,
          style: kFontSize!=null?TextStyle(
            fontSize: kFontSize,color: textColor
          ):Theme.of(context).textTheme.bodyLarge),
    );
  }
}
class AlertLabel extends StatelessWidget {
  final String label;
  final Color? backgroundColor;
  final Color? iconColor;
  final double? width;
  final double? height;
  final double? radius;
  final Color? textColor;
  final IconData? iconData;
  final double? kFontSize;
  const AlertLabel(
      {super.key,
        this.radius,
        this.iconData,
        this.kFontSize,
        this.textColor,
        this.backgroundColor,
        required this.label,
        this.iconColor,
        this.height,
        this.width});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(label,
          style:  KCustomTextStyle.kSemiBold(context, FontSize.kSmall14,KConstantColors.primaryColor))
    );
  }
}
class CustomLabelWithTap extends StatelessWidget {
  final String label;
  final dynamic onTap;
  final Color? backgroundColor;
  final Color? iconColor;
  final double? width;
  final double? height;
  final double? radius;
  final Color? textColor;
  final IconData? iconData;
  final double? kFontSize;
  final FontWeight? kFontWeight;
  const CustomLabelWithTap(
      {super.key,
        required this.onTap,
        this.radius,
        this.iconData,
        this.kFontSize,
        this.kFontWeight,
        this.textColor,
        this.backgroundColor,
        required this.label,
        this.iconColor,
        this.height,
        this.width});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:  (){
    onTap();
    },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Text(label,
            style: kFontSize!=null?TextStyle(
              fontSize: kFontSize,
              fontWeight: kFontWeight
            ):Theme.of(context).textTheme.bodyLarge),
      ),
    );
  }
}
