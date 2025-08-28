import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/CustomerCustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/customerNavDrawer.dart';
// import 'package:responsive_framework/responsive_breakpoints.dart';
import 'package:responsive_framework/responsive_framework.dart';
// import 'package:responsive_framework/responsive_row_column.dart';

import '../../../provider/auth_provider.dart';
import '../../../utils/constants/font_size.dart';
import '../../../utils/constants/text_styles.dart';
import '../../../widgets/CustomAppBar.dart';

class ActivityCustomerDashboard extends HookConsumerWidget {
  const ActivityCustomerDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return ResponsiveBreakpoints.of(context).isDesktop
        ? Scaffold(
            appBar: PreferredSize(
                child: CustomerCustomAppBar(),
                preferredSize: const Size.fromHeight(50)),
            drawerEnableOpenDragGesture: true,
            drawer: customerNavDrawer(index: 0),
            backgroundColor: KConstantColors.backgroundColor,
            body: SizedBox(
              width: double.infinity,
              child: ResponsiveRowColumn(
                layout: ResponsiveRowColumnType.ROW,
                children: [
                  if (ResponsiveBreakpoints.of(context).isDesktop)
                    ResponsiveRowColumnItem(
                      child: customerNavDrawer(index: 0),
                    ),
                  ResponsiveRowColumnItem(child: Spacer()),
                  ResponsiveRowColumnItem(
                    child: ResponsiveRowColumn(
                      rowMainAxisAlignment: MainAxisAlignment.center,
                      columnCrossAxisAlignment: CrossAxisAlignment.center,
                      columnMainAxisAlignment: MainAxisAlignment.center,
                      rowMainAxisSize: MainAxisSize.max,
                      columnMainAxisSize: MainAxisSize.max,
                      layout: ResponsiveRowColumnType.COLUMN,
                      children: [
                        ResponsiveRowColumnItem(
                          rowFlex: 1,
                          child: Text(
                            "Welcome To Customer Dashboard",
                            style: KCustomTextStyle.kBold(
                                context,
                                FontSize.kNormal,
                                KConstantColors.bgColorFaint,
                                false,
                                FontWeight.w700,
                                0.9),
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ResponsiveRowColumnItem(child: Spacer()),
                ],
              ),
            ),
          )
        : Scaffold(
            appBar: PreferredSize(
                child: CustomerCustomAppBar(),
                preferredSize: const Size.fromHeight(50)),
            drawerEnableOpenDragGesture: true,
            endDrawer: customerNavDrawer(index: 0),
            backgroundColor: KConstantColors.backgroundColor,
            body: SizedBox(
              width: double.infinity,
              child: ResponsiveRowColumn(
                layout: ResponsiveRowColumnType.ROW,
                children: [
                  if (ResponsiveBreakpoints.of(context).isDesktop)
                    ResponsiveRowColumnItem(
                      child: customerNavDrawer(index: 0),
                    ),
                  ResponsiveRowColumnItem(child: Spacer()),
                  ResponsiveRowColumnItem(
                    child: ResponsiveRowColumn(
                      rowMainAxisAlignment: MainAxisAlignment.center,
                      columnCrossAxisAlignment: CrossAxisAlignment.center,
                      columnMainAxisAlignment: MainAxisAlignment.center,
                      rowMainAxisSize: MainAxisSize.max,
                      columnMainAxisSize: MainAxisSize.max,
                      layout: ResponsiveRowColumnType.COLUMN,
                      children: [
                        ResponsiveRowColumnItem(
                          rowFlex: 1,
                          child: Text(
                            "Welcome To Customer Dashboard",
                            style: KCustomTextStyle.kBold(
                                context,
                                FontSize.kNormal,
                                KConstantColors.bgColorFaint,
                                false,
                                FontWeight.w700,
                                0.9),
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ResponsiveRowColumnItem(child: Spacer()),
                ],
              ),
            ),
          );
  }
}
