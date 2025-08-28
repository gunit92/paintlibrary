import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/all_login_notifications.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class CustomAppBar extends HookConsumerWidget {
  CustomAppBar(this.index);

  int index = 0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 2),
      child: AppBar(
        backgroundColor: KConstantColors.primaryColor.withOpacity(0.4),
        // elevation: 8,
        toolbarHeight: 100,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 20.0, top: 0, bottom: 0),
          child: SizedBox(
            height: 200,
            width: 200,
            child: Image.asset(
              CustomAsset.backgroundRemovedLogo,
              fit: BoxFit.cover,
            ),
          ),
        ),
        title: Text(
          "PaintLib",
          style: KCustomTextStyle.kBold(
              context, FontSize.kNormal18, KConstantColors.blackColor),
        ),
        centerTitle: false,
        actions: [
          IconButton(
              onPressed: (){
                showDialog(
                  context: context,
                  barrierColor: Colors.transparent,
                  builder: (BuildContext context) {
                    return Dialog(
                        elevation: 8,
                        insetPadding: EdgeInsets.only(
                          top: AppBar().preferredSize.height + 10,
                          right: 100, // Align to the right
                        ),
                        alignment: Alignment.topRight,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: All_Notification()
                    );
                  },
                );
              },
              icon: Icon(Icons.notifications)
          ),
          ResponsiveBreakpoints.of(context).isDesktop ?
          SizedBox():
          IconButton(
            onPressed: (){
              showDialog(context: context, builder: (BuildContext context) {
                return AlertDialog(
                  insetPadding: EdgeInsets.zero,
                  contentPadding: EdgeInsets.zero,
                  alignment: Alignment.centerRight,
                  content: SizedBox(width: 200, child: adminNavDrawer(index: index)),
                );
              }, );
            },
            icon: Icon(Icons.menu),
          ),
          SizedBox(width: 20,),
        ],
      ),
    );
  }
}
