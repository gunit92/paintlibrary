import 'package:flutter/material.dart';
import 'package:paint_lib/utils/constants/colors.dart';

class ContainerBorder extends StatelessWidget {
  Widget? child;
  double? width;
  double? height;

  ContainerBorder({this.child,this.width,this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all( 10.0),
      decoration:BoxDecoration(
        gradient: RadialGradient(
            colors: [
              KConstantColors.whiteColor,
              KConstantColors.primaryColor,
            ],),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2), // Customize shadow color
            spreadRadius: 3,
            blurRadius: 8,
            offset: Offset(0, 4), // Position of the shadow
          ),
        ],
        // color: white.withOpacity(0.5),
        borderRadius: const BorderRadius.all(Radius.circular(100)),),
      child: child,
    );
  }
}