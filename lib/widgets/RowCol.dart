import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class RowCol extends StatelessWidget {
  List<Widget> children;
  double? width;
  double? height;
  MainAxisAlignment? mainAxis;
  CrossAxisAlignment? crossAxis;

  RowCol({this.crossAxis,this.mainAxis,required this.children,this.width,this.height});

  @override
  Widget build(BuildContext context) {
    return kIsWeb?Row(
      mainAxisAlignment:mainAxis??MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: crossAxis??CrossAxisAlignment.start,
      children: children,
    ):
    Column(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: crossAxis??CrossAxisAlignment.center,
      children:children,
    );
  }
}