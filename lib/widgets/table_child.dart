import 'package:flutter/material.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:responsive_framework/responsive_framework.dart';

class TableChild extends StatelessWidget {
  List<dynamic> list = [];

  TableChild(this.list);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
          color: KConstantColors.backgroundColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            const BoxShadow(
              color: KConstantColors.lightGrey,
              offset: Offset(2, 4),
              blurRadius: 0.9,
            )
          ]),
      child: ResponsiveRowColumn(
          columnCrossAxisAlignment: CrossAxisAlignment.center,
          columnMainAxisAlignment: MainAxisAlignment.center,
          rowMainAxisSize: MainAxisSize.max,
          columnMainAxisSize: MainAxisSize.max,
          layout: ResponsiveRowColumnType.ROW,
          children: [
            ...list
                .map((e) => ResponsiveRowColumnItem(
                    child: SizedBox(
                        width: 145,
                        child: Text(
                          e.toString(),
                          style: KCustomTextStyle.kSemiBold(
                              context, FontSize.kSmall14),
                        ))))
                .toList(),
            const ResponsiveRowColumnItem(child: Icon(Icons.edit)),
            const ResponsiveRowColumnItem(
              child: SizedBox(
                width: 70,
              ),
            ),
            const ResponsiveRowColumnItem(
                child: Icon(
              Icons.delete,
              color: KConstantColors.darkRedColor,
            ))
          ]),
    ));
  }
}
