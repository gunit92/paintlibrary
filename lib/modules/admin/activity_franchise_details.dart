import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityFranchiseDetails extends HookConsumerWidget {
  const ActivityFranchiseDetails({super.key, required this.franchise});
  final FranchiseModel franchise;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var desktop = ResponsiveBreakpoints.of(context).equals(DESKTOP);

    // useEffect(() {
    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     ref.read(franchiseStateProvider.notifier).fetchFranchise(context);
    //   });
    //   return null;
    // }, []);

    return desktop
        ? Scaffold(
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: CustomAppBar(3),
            ),
            drawerEnableOpenDragGesture: true,
            drawer: adminNavDrawer(
              index: 3,
            ),
            backgroundColor: KConstantColors.backgroundColor,
            body: ResponsiveRowColumn(
              layout: ResponsiveRowColumnType.ROW,
              children: [
                if (ResponsiveBreakpoints.of(context).isDesktop)
                  ResponsiveRowColumnItem(
                    child: adminNavDrawer(
                      index: 3,
                    ),
                  ),
                ResponsiveRowColumnItem(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.82,
                      child: Card(
                        elevation: 10,
                        color: Colors.white,
                        child: ResponsiveRowColumn(
                          rowMainAxisAlignment: MainAxisAlignment.start,
                          columnCrossAxisAlignment: CrossAxisAlignment.start,
                          columnMainAxisAlignment: MainAxisAlignment.start,
                          rowMainAxisSize: MainAxisSize.max,
                          columnMainAxisSize: MainAxisSize.max,
                          layout: ResponsiveRowColumnType.COLUMN,
                          children: [
                            ResponsiveRowColumnItem(
                              child: Row(
                                children: [
                                  ResponsiveRowColumnItem(
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                          top: 20.0, left: 20.0),
                                      child: Text(
                                        "${franchise.firstName} ",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 24,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Spacer(),
                                  const ResponsiveRowColumnItem(
                                      child: SizedBox(height: 15)),
                                  ResponsiveRowColumnItem(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 25, vertical: 25),
                                      child: Container(
                                        height: 100,
                                        width: 100,
                                        decoration: BoxDecoration(
                                          color: Colors.blueGrey.shade100,
                                          border:
                                              Border.all(color: Colors.black),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Aadhar Card",
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ResponsiveRowColumnItem(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: Colors.black)),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                "Personal details",
                                                textAlign: TextAlign.start,
                                                style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.w600),
                                              ),
                                              Row(
                                                children: [
                                                  Text("Full name : "),
                                                  Text(
                                                      "${franchise.firstName} ${franchise.lastName}"),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  Text("Email : "),
                                                  Text(
                                                      franchise.email ?? "N/A"),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  Text("Contact No : "),
                                                  Text(
                                                      franchise.mobNo ?? "N/A"),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  Text("Address : "),
                                                  Text(franchise.address ??
                                                      "N/A"),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          height: 100,
                                          width: 200,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.black,
                                            ),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Account Details",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        : Scaffold();
  }
}
