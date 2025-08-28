import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/OtherCustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/franchiseNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityFranchiseFeedbackList extends HookConsumerWidget {
  ActivityFranchiseFeedbackList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ResponsiveBreakpoints.of(context).isDesktop
        ? Scaffold(
      appBar: PreferredSize(child: OtherCustomAppBar(15), preferredSize: Size.fromHeight(50)),
      drawerEnableOpenDragGesture: true,
      drawer: franchiseNavDrawer(index: 15),
      backgroundColor: KConstantColors.backgroundColor,
      body: ResponsiveRowColumn(
        layout: ResponsiveRowColumnType.ROW,
        children: [
          if (ResponsiveBreakpoints.of(context).isDesktop)
            ResponsiveRowColumnItem(
              child: franchiseNavDrawer(index: 15),
            ),
          ResponsiveRowColumnItem(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                elevation: 2,
                color: Colors.white,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.82,
                  child: ResponsiveRowColumnItem(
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
                                  padding: EdgeInsets.only(top: 20.0, left: 20.0),
                                  child: Text(
                                    "Feedback Form",
                                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        ResponsiveRowColumnItem(
                          child: Row(
                            children: [
                              ResponsiveRowColumnItem(
                                child: Padding(
                                  padding: EdgeInsets.only(top: 20.0, left: 20.0),
                                  child: Center(
                                    child: ElevatedButton(
                                      onPressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            final _nameController = TextEditingController();
                                            final _emailController = TextEditingController();
                                            final _locationController = TextEditingController();
                                            final _feedbackController = TextEditingController();
                                            return AlertDialog(
                                              title: Padding(
                                                padding: const EdgeInsets.only(top: 10.0),
                                                child: Center(child: Text("Submit Feedback",style: TextStyle(fontSize: 20),)),
                                              ),
                                              content: Container(
                                                width: 300,
                                                height: 500,
                                                child: SingleChildScrollView(
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      // SizedBox(height: 30,),
                                                      // Name field
                                                      // Text("Name"),
                                                      TextField(
                                                        controller: _nameController,
                                                        maxLength: 250,
                                                        decoration: InputDecoration(
                                                          hintText: "Enter your name",
                                                        ),
                                                      ),
                                                      SizedBox(height: 20),
                                                      // Email field
                                                      // Text("Email"),
                                                      TextField(
                                                        controller: _emailController,
                                                        maxLength: 250,
                                                        decoration: InputDecoration(
                                                          hintText: "Enter your email",
                                                        ),
                                                      ),
                                                      SizedBox(height: 20),
                                                      // Location field
                                                      // Text("Location"),
                                                      TextField(
                                                        controller: _locationController,
                                                        maxLength: 500,
                                                        decoration: InputDecoration(
                                                          hintText: "Enter your location",
                                                        ),
                                                      ),
                                                      SizedBox(height: 20),
                                                      // Feedback Description field
                                                      // Text("Feedback Description"),
                                                      TextField(
                                                        controller: _feedbackController,
                                                        maxLength: 1000,
                                                        maxLines: 4,
                                                        decoration: InputDecoration(
                                                          hintText: "Enter feedback description",
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: Text("Cancel"),
                                                ),
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: Text("Submit"),
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      },
                                      child: Text("Feedback Form"),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ):Scaffold(
        appBar: PreferredSize(child: OtherCustomAppBar(15), preferredSize: Size.fromHeight(50)),
        drawerEnableOpenDragGesture: true,
        endDrawer: franchiseNavDrawer(index: 15),
        body: Text("data"),
    );
  }
}
