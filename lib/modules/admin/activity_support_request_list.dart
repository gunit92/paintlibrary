import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/provider/support_request_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityAdminSupportRequestList extends HookConsumerWidget {
  ActivityAdminSupportRequestList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final supportRequestAsyncValue = ref.watch(supportRequestStateProvider);
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(supportRequestStateProvider.notifier).fetchSupportRequest(context);
      });
      return null;
    }, []);

    return ResponsiveBreakpoints.of(context).isDesktop ?
    Scaffold(
        appBar: PreferredSize(child: CustomAppBar(16), preferredSize: Size.fromHeight(50)),
        drawerEnableOpenDragGesture: true,
        drawer: adminNavDrawer(index: 16),
        backgroundColor: KConstantColors.backgroundColor,
        body: ResponsiveRowColumn(
          layout: ResponsiveRowColumnType.ROW,
          children: [
            if(ResponsiveBreakpoints.of(context).isDesktop)
              ResponsiveRowColumnItem(
                child: adminNavDrawer(index: 16),
              ),
            ResponsiveRowColumnItem(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  elevation: 2,
                  color: Colors.white,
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
                                    "Support Requests",
                                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                              ResponsiveRowColumnItem(
                                  child: SizedBox(width: 800)
                              ),
                              ResponsiveRowColumnItem(
                                child: Align(
                                  alignment: Alignment.topRight,
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 20.0,right: 20.0),
                                    child: Container(
                                      height: 35,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        ResponsiveRowColumnItem(
                            child: SizedBox(
                              height: 50,
                            )
                        ),
                        ResponsiveRowColumnItem(
                          rowFlex: 1,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal:16.0 ),
                            child: Container(
                              height: 35 ,
                              width: 1200,
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              color: KConstantColors.lightGrey,
                              child: Row(
                                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: const [
                                    SizedBox(width: 30,),
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        'Name',
                                        style: TextStyle(color:KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 130,
                                    ),
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        'Email',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 130,
                                    ),
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        'Mobile Number',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 100,
                                    ),
                                    // SizedBox(
                                    //   width: 150,
                                    //   child: Text(
                                    //     'Location',
                                    //     style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                    //   ),
                                    // ),
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        'User Type',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 150,
                                    ),
                                    SizedBox(
                                      width: 180,
                                      child: Text(
                                        'Description',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ]
                              ),
                            ),
                          ),
                        ),
                        if(supportRequestAsyncValue.supportRequests!=null)
                        ResponsiveRowColumnItem(
                          child: Container(
                              width: 1220,
                              height: 500,
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                  child: ListView.builder(
                                    itemCount: supportRequestAsyncValue.supportRequests!.length,
                                    itemBuilder: (BuildContext context, int index) {
                                      return Card(
                                        child: Container(
                                          color: KConstantColors.whiteColor,
                                          padding: const EdgeInsets.all(8.0),
                                          child: Row(
                                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                width: 30,
                                              ),
                                              SizedBox(
                                                  width: 100,
                                                  child: Text(
                                                      supportRequestAsyncValue.supportRequests?[index].name ?? "N/A"
                                                  )
                                              ),
                                              SizedBox(
                                                width: 100,
                                              ),
                                              SizedBox(
                                                width: 150,
                                                child: Text(
                                                    supportRequestAsyncValue.supportRequests?[index].email ?? "N/A"
                                                ),
                                              ),
                                              SizedBox(
                                                width: 100,
                                              ),
                                              SizedBox(
                                                width: 100,
                                                child: Text(
                                                    supportRequestAsyncValue.supportRequests?[index].mobNo ?? "9999999999"
                                                ),
                                              ),
                                              SizedBox(
                                                width: 120,
                                              ),
                                              SizedBox(
                                                width: 100,
                                                child: Text(
                                                  (supportRequestAsyncValue.supportRequests?[index].role ?? "N/A")
                                                      .replaceAll('_', ' ') // Replace underscores with spaces
                                                      .split(' ') // Split the string into words
                                                      .map((word) => word[0].toUpperCase() + word.substring(1)) // Capitalize each word
                                                      .join(' '), // Join the words back together
                                                ),
                                              ),
                                              SizedBox(
                                                width: 130,
                                              ),
                                              SizedBox(
                                                width: 230,
                                                child: Text(
                                                  supportRequestAsyncValue.supportRequests?[index].description ?? "N/A",
                                                  maxLines: null,  // Allow the text to take as many lines as needed
                                                  overflow: TextOverflow.visible,  // Ensures text won't get cut off
                                                  softWrap: true,  // Ensures the text wraps to the next line when needed
                                                  textAlign: TextAlign.start,  // Optional, if you want to control the alignment
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  )
                              )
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
        :
    Scaffold(
        appBar: PreferredSize(child: CustomAppBar(16), preferredSize: Size.fromHeight(50)),
        drawerEnableOpenDragGesture: true,
        endDrawer: adminNavDrawer(index: 16),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 25.0,left: 20),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Support Requests",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
              if(supportRequestAsyncValue.supportRequests != null)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    itemCount: supportRequestAsyncValue.supportRequests!.length,
                    itemBuilder: (BuildContext context, int index) {
                      // final feed = _getList[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: supportRequestAsyncValue.supportRequests?[index].name ?? "N/A",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black, // Color for the content
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: supportRequestAsyncValue.supportRequests?[index].email ?? "N/A",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: supportRequestAsyncValue.supportRequests?[index].role ?? "N/A",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                // RichText(
                                //   text: TextSpan(
                                //     children: [
                                //       TextSpan(
                                //         text: "${supportRequestAsyncValue.supportRequests![index].location?.area ?? "N/A"} - ${supportRequestAsyncValue.supportRequests?[index].location?.pinCode ?? "N/A"}",
                                //         style: TextStyle(
                                //           fontSize: 16,
                                //           color: Colors.black,
                                //         ),
                                //       ),
                                //     ],
                                //   ),
                                // ),
                                SizedBox(height: 10),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: supportRequestAsyncValue.supportRequests?[index].description ?? "N/A",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                )
                ,
              ),
          ],
        ),
      );
  }
}