import 'package:flutter/material.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:responsive_framework/responsive_framework.dart';

class TableHeader extends StatelessWidget {
  List<String> list = [];

  TableHeader(this.list);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: KConstantColors.header,
        body: ResponsiveRowColumn(
          rowPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          columnCrossAxisAlignment: CrossAxisAlignment.center,
          columnMainAxisAlignment: MainAxisAlignment.center,
          rowMainAxisSize: MainAxisSize.max,
          columnMainAxisSize: MainAxisSize.max,
          layout: ResponsiveRowColumnType.ROW,
          children: list
              .map((e) => ResponsiveRowColumnItem(
                  child: SizedBox(
                      width: 145,
                      child: Text(
                        e.toString(),
                        style:
                            KCustomTextStyle.kBold(context, FontSize.kSmall14),
                      ))))
              .toList(),
        ));
  }
}
