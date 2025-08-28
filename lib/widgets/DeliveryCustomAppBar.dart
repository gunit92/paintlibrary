import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/provider/feedback_provider.dart';
import 'package:paint_lib/provider/profile_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/all_login_notifications.dart';
import 'package:paint_lib/widgets/navDrawer/deliveryNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class DeliveryCustomAppBar extends HookConsumerWidget {
  DeliveryCustomAppBar(this.index);

  int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final authState = ref.watch(authStateProvider);
    // final auth = ref.read(authStateProvider).userType;
    final franchiseAsyncValue = ref.watch(profileStateProvider);
    useEffect((){
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(profileStateProvider.notifier).fetchDeliveryProfile(context,ref);
      });
      return null;
    },[]);

    return PreferredSize(
      preferredSize: const Size.fromHeight(50),
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 2),
          child: ResponsiveBreakpoints.of(context).isDesktop? AppBar(
            backgroundColor: KConstantColors.primaryColor.withOpacity(0.4),
            toolbarHeight: 50,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            leading: Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 0, bottom: 0),
              child: Image.asset(CustomAsset.logo),
            ),
            title: Text(
              "PaintLib",
              style: KCustomTextStyle.kBold(
                  context, FontSize.kNormal18, KConstantColors.blackColor),
            ),
            centerTitle: false,
            actions: [
              if(franchiseAsyncValue.franchises != null)
              // authState.isAuthenticated && franchiseAsyncValue.franchises!=null?
              //     if(authState.isAuthenticated && franchiseAsyncValue.franchises!=null)
              Padding(
                  padding: const EdgeInsets.only(right: 20.0),
                  child: InkWell(
                    onTap: (){
                      _showProfilePopup(context, franchiseAsyncValue.franchises!,ref);
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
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
                        SizedBox(width: 20,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(franchiseAsyncValue.franchises!.firstName!+" "+franchiseAsyncValue.franchises!.lastName!,style: TextStyle(fontWeight: FontWeight.w600,fontSize: FontSize.kXLarge),),
                            Text(franchiseAsyncValue.franchises!.location!.area!+" ("+franchiseAsyncValue.franchises!.location!.pinCode!+" )",style: TextStyle(fontWeight: FontWeight.w400,fontSize: FontSize.kReguler)),
                          ],
                        ),
                        Padding(
                            padding: const EdgeInsets.only(right: 20.0,left: 5),
                            child:
                            // ResponsiveBreakpoints.of(context).isDesktop?
                            CircleAvatar(
                              radius: 18,
                              backgroundImage: AssetImage(CustomAsset.customer),
                            )),
                      ],
                    ),
                  )
              ),
            ],
          ) : AppBar(
            backgroundColor: KConstantColors.primaryColor.withOpacity(0.4),
            toolbarHeight: 50,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            leading: Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 0, bottom: 0),
              child: Image.asset(CustomAsset.logo),
            ),
            title: Text(
              "PaintLib",
              style: KCustomTextStyle.kBold(
                  context, FontSize.kNormal18, KConstantColors.blackColor),
            ),
            centerTitle: false,
            actions: [
              Row(
                children: [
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
                  // IconButton(onPressed: (){}, icon: Icon(Icons.menu)),
                  IconButton(onPressed: (){
                    showDialog(context: context, builder: (BuildContext context) {
                      return AlertDialog(
                        insetPadding: EdgeInsets.zero,
                        contentPadding: EdgeInsets.zero,
                        alignment: Alignment.centerRight,
                        content: SizedBox(width: 200, child: deliveryNavDrawer(index: index)),
                      );
                    }, );
                  },
                    icon: Icon(Icons.menu),
                  ),
                ],
              ),
            ],
          )
      ),
    );
  }

  void _showProfilePopup(BuildContext context,FranchiseModel franchiseModel,WidgetRef ref) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          insetPadding: const EdgeInsets.only(top: 55, right: 20),
          backgroundColor: Colors.transparent,
          child: Align(
            alignment: Alignment.topRight,
            child: Material(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 5,
              child: Container(
                  width: 400,
                  height: 380,
                  padding: const EdgeInsets.all(16),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundImage: AssetImage(CustomAsset.customer),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              "${franchiseModel.firstName ?? "N/A"} ${franchiseModel.lastName ?? "N/A"}",
                              style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        Divider(
                          height: 20,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.email,size: 30,color: KConstantColors.primaryColor),
                            SizedBox(width: 10,),
                            Text(
                                franchiseModel.email??"N/A",
                              style: TextStyle(fontSize: 18),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start, // Aligns text to start
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 2.0),
                              child: Image.asset(CustomAsset.placeHolder, width: 35, height: 35),
                            ),
                            SizedBox(width: 5),
                            Expanded( // Prevents overflow and allows wrapping
                              child: Text(
                                franchiseModel.address ?? "N/A",
                                style: TextStyle(fontSize: 18),
                                softWrap: true, // Allows text to wrap
                                overflow: TextOverflow.visible, // Shows full text on new line
                              ),
                            ),
                          ],
                        ),


                        // Row(
                        //   children: [
                        //     SizedBox(width: 40,),
                        //     Text("\t${franchiseModel.location!.pinCode ?? "N/A"}",style: TextStyle(fontSize: 18),
                        //     )
                        //   ],
                        // ),
                        SizedBox(height: 15),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.phone,size: 30,color: KConstantColors.primaryColor),
                            SizedBox(width: 10,),
                            Text(
                              franchiseModel.mobNo??"N/A",
                              style: TextStyle(fontSize: 18),
                            ),
                          ],
                        ),
                        Divider(
                          height: 20,
                        ),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: ElevatedButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      TextEditingController _feedbackDescriptionController = TextEditingController();
                                      return AlertDialog(
                                        title: Padding(
                                          padding: const EdgeInsets.only(top: 10.0),
                                          child: Center(child: Text("Feedback",style: TextStyle(fontSize: 20),)),
                                        ),
                                        content: Container(
                                          width: 300,
                                          height: 150,
                                          child: SingleChildScrollView(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                TextField(
                                                  controller: _feedbackDescriptionController,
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
                                              if (_feedbackDescriptionController.text.isEmpty) {
                                                // Show toast if the feedback description is empty
                                                Fluttertoast.showToast(
                                                  msg: "Please enter feedback",
                                                  toastLength: Toast.LENGTH_SHORT,
                                                  gravity: ToastGravity.BOTTOM, // Position of the toast
                                                  backgroundColor: Colors.red,
                                                  textColor: Colors.white,
                                                  fontSize: 16.0,
                                                );
                                              } else {
                                                // Proceed if the feedback description is not empty
                                                ref.read(feedbackStateProvider.notifier).addDeliveryFeedback(
                                                  context,
                                                  ref,
                                                  _feedbackDescriptionController.text,
                                                );
                                                Navigator.of(context).pop();
                                              }
                                            },
                                            child: Text("Submit"),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                                child: Text("Share Your Feedback"),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
              ),
            ),
          ),
        );
      },
    );
  }
}
