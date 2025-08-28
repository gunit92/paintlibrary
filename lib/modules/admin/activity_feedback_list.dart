import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/provider/feedback_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityAdminFeedbackList extends HookConsumerWidget {
  ActivityAdminFeedbackList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final feedbackAsyncValue = ref.watch(feedbackStateProvider);
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(feedbackStateProvider.notifier).fetchFeedback(context);
      });
      return null;
    }, []);

    return
      ResponsiveBreakpoints.of(context).isDesktop ?
      Scaffold(
        appBar: PreferredSize(child: CustomAppBar(15), preferredSize: Size.fromHeight(50)),
        drawerEnableOpenDragGesture: true,
        drawer: adminNavDrawer(index: 15),
        backgroundColor: KConstantColors.backgroundColor,
        body: ResponsiveRowColumn(
          layout: ResponsiveRowColumnType.ROW,
          children: [
            if(ResponsiveBreakpoints.of(context).isDesktop)
              ResponsiveRowColumnItem(
                child: adminNavDrawer(index: 15),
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
                                    "Feedbacks",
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
                                      width: 70,
                                    ),
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        'Email',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 80,
                                    ),
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        'Mobile Number',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 70,
                                    ),
                                    SizedBox(
                                      width: 150,
                                      child: Text(
                                        'Location',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 70,
                                    ),
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        'User Type',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 70,
                                    ),
                                    SizedBox(
                                      width: 180,
                                      child: Text(
                                        'Feedback Description',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ]
                              ),
                            ),
                          ),
                        ),
                        if(feedbackAsyncValue.feedbacks!=null)
                        ResponsiveRowColumnItem(
                          child: Container(
                              width: 1220,
                              height: 500,
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                  child: ListView.builder(
                                    itemCount: feedbackAsyncValue.feedbacks!.length,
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
                                                width: 20,
                                              ),
                                              SizedBox(
                                                  width: 100,
                                                  child: Text(
                                                      feedbackAsyncValue.feedbacks?[index].name ?? "N/A"
                                                  )
                                              ),
                                              SizedBox(
                                                width:50,
                                              ),
                                              SizedBox(
                                                width: 150,
                                                child: Text(
                                                    feedbackAsyncValue.feedbacks?[index].email ?? "N/A"
                                                ),
                                              ),
                                              SizedBox(
                                                width: 60,
                                              ),
                                              SizedBox(
                                                width: 100,
                                                child: Text(
                                                    feedbackAsyncValue.feedbacks?[index].mobNo ?? "9999999999"
                                                ),
                                              ),
                                              SizedBox(
                                                width: 60,
                                              ),
                                              SizedBox(
                                                width: 200,
                                                child: Text(
                                                    "${feedbackAsyncValue.feedbacks![index].location?.area?? "N/A"} - ${feedbackAsyncValue.feedbacks?[index].location?.pinCode ?? "N/A"}"
                                                    // feed['location'], textAlign: TextAlign.center
                                                ),
                                              ),
                                              SizedBox(
                                                width: 40,
                                              ),
                                              SizedBox(
                                                width: 100,
                                                child: Text(
                                                  (feedbackAsyncValue.feedbacks?[index].role ?? "N/A")
                                                      .replaceAll('_', ' ') // Replace underscores with spaces
                                                      .split(' ') // Split the string into words
                                                      .map((word) => word[0].toUpperCase() + word.substring(1)) // Capitalize each word
                                                      .join(' '), // Join the words back together
                                                ),
                                              ),
                                              SizedBox(
                                                width: 50,
                                              ),
                                              SizedBox(
                                                width: 230,
                                                child: Text(
                                                    feedbackAsyncValue.feedbacks?[index].feedbackDescription ?? "N/A"
                                                    // feed['feedback'], textAlign: TextAlign.center
                                                ),
                                              ),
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
        appBar: PreferredSize(child: CustomAppBar(15), preferredSize: Size.fromHeight(50)),
        drawerEnableOpenDragGesture: true,
        endDrawer: adminNavDrawer(index: 15),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 25.0,left: 20),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Feedbacks",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
              if(feedbackAsyncValue.feedbacks != null)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    itemCount: feedbackAsyncValue.feedbacks!.length,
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
                                        text: feedbackAsyncValue.feedbacks?[index].name ?? "N/A",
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
                                        text: feedbackAsyncValue.feedbacks?[index].email ?? "N/A",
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
                                        text: (feedbackAsyncValue.feedbacks?[index].role ?? "N/A")
                                            .replaceAll('_', ' ')
                                            .split(' ')
                                            .map((word) => word[0].toUpperCase() + word.substring(1))
                                            .join(' '),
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
                                        text: "${feedbackAsyncValue.feedbacks![index].location?.area ?? "N/A"} - ${feedbackAsyncValue.feedbacks?[index].location?.pinCode ?? "N/A"}",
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
                                        text: feedbackAsyncValue.feedbacks?[index].feedbackDescription ?? "N/A",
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
