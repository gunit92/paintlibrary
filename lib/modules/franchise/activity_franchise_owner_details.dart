import 'package:flutter/material.dart';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/widgets/OtherCustomAppBar.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityFranchiseOwnerDetails extends HookConsumerWidget {
  const ActivityFranchiseOwnerDetails({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ResponsiveBreakpoints.of(context).isDesktop
        ? Scaffold(
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: OtherCustomAppBar(0),
            ),
          )
        : Scaffold();
  }
}
