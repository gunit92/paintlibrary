import 'package:flutter/material.dart';
import 'package:paint_lib/utils/constants/colors.dart';

class ContainerDrawer extends StatelessWidget {
  Widget? child;
  double? width;
  double? height;
  bool selected=false;

  ContainerDrawer({this.child,this.width,this.height,required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width??35,
      height: height??35,
      padding: const EdgeInsets.all( 6.0),
      decoration:BoxDecoration(
        gradient: RadialGradient(
            colors: [
              KConstantColors.whiteColor,
              selected?KConstantColors.grey:KConstantColors.primaryColor,
            ],),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2), // Customize shadow color
            spreadRadius: 2,
            blurRadius: 4,
            offset: Offset(0, 2), // Position of the shadow
          ),
        ],
        // color: white.withOpacity(0.5),
        borderRadius: const BorderRadius.all(Radius.circular(100)),),
      child: child,
    );
  }
}