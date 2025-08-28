import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/provider/feedback_provider.dart';
import 'package:paint_lib/provider/notification_provider.dart';
import 'package:paint_lib/provider/profile_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/all_login_notifications.dart';
import 'package:responsive_framework/responsive_framework.dart';

class OtherCustomAppBar extends HookConsumerWidget {
  OtherCustomAppBar(this.index);

  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final franchiseAsyncValue = ref.watch(profileStateProvider);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(profileStateProvider.notifier).fetchFranchiseProfile(context, ref);
        ref.read(notificationStateProvider.notifier).fetchNotification(context, ref);
      });
      return null;
    }, []);

    return PreferredSize(
      preferredSize: const Size.fromHeight(50),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 2),
        child: AppBar(
          backgroundColor: KConstantColors.primaryColor.withOpacity(0.4),
          toolbarHeight: 50,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          leading: Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Image.asset(CustomAsset.logo),
          ),
          title: Text(
            "PaintLib",
            style: KCustomTextStyle.kBold(
                context, FontSize.kNormal18, KConstantColors.blackColor),
          ),
          centerTitle: false,
          actions: [
            // Notification Icon (unchanged, appears on both mobile and desktop)
            IconButton(
              onPressed: () {
                showDialog(
                  context: context,
                  barrierColor: Colors.transparent,
                  builder: (BuildContext context) {
                    return Dialog(
                      elevation: 8,
                      insetPadding: EdgeInsets.only(
                        top: AppBar().preferredSize.height + 10,
                        right: 20,
                      ),
                      alignment: Alignment.topRight,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: All_Notification(),
                    );
                  },
                );
              },
              icon: Icon(Icons.notifications),
            ),
            // Conditional Action: Menu Icon for Mobile, Profile Icon for Desktop
            if (ResponsiveBreakpoints.of(context).isMobile)
              Padding(
                padding: const EdgeInsets.only(right: 20.0),
                child: IconButton(
                  onPressed: () {
                    Scaffold.of(context).openEndDrawer(); // Opens the endDrawer
                  },
                  icon: Icon(Icons.menu),
                ),
              )
            else if (franchiseAsyncValue.franchises != null)
              Padding(
                padding: const EdgeInsets.only(right: 20.0),
                child: InkWell(
                  onTap: () {
                    _showProfilePopup(context, franchiseAsyncValue.franchises!, ref);
                  },
                  child: Row(
                    children: [
                      SizedBox(width: 10),
                      CircleAvatar(
                        radius: 18,
                        backgroundImage: AssetImage(CustomAsset.customer),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showProfilePopup(BuildContext context, FranchiseModel franchiseModel, WidgetRef ref) {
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
                height: 400,
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage(CustomAsset.customer),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "${franchiseModel.firstName ?? "N/A"} ${franchiseModel.lastName ?? "N/A"}",
                          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Divider(height: 20),
                    Row(
                      children: [
                        Icon(Icons.email, size: 30, color: KConstantColors.primaryColor),
                        SizedBox(width: 10),
                        Text(franchiseModel.email ?? "N/A", style: TextStyle(fontSize: 18)),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Image.asset(CustomAsset.placeHolder, width: 35, height: 35),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text("${franchiseModel.address ?? "N/A"}", style: TextStyle(fontSize: 18)),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Icon(Icons.phone, size: 30, color: KConstantColors.primaryColor),
                        SizedBox(width: 10),
                        Text(franchiseModel.mobNo ?? "N/A", style: TextStyle(fontSize: 18)),
                      ],
                    ),
                    Divider(height: 20),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                TextEditingController _feedbackDescriptionController = TextEditingController();
                                return AlertDialog(
                                  title: Row(
                                    children: [
                                      Text("Feedback", style: TextStyle(fontSize: 20)),
                                      Spacer(),
                                      IconButton(
                                        icon: Icon(Icons.close, color: Colors.red),
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                      )
                                    ],
                                  ),
                                  content: TextField(
                                    controller: _feedbackDescriptionController,
                                    maxLength: 1000,
                                    maxLines: 4,
                                    decoration: InputDecoration(
                                      hintText: "Enter feedback description",
                                      border: OutlineInputBorder(),
                                    ),
                                  ),
                                  actions: [
                                    ElevatedButton(
                                      onPressed: () {
                                        if (_feedbackDescriptionController.text.trim().isEmpty) {
                                          Fluttertoast.showToast(msg: "Please Enter Feedback", webShowClose: true);
                                        } else {
                                          ref.read(feedbackStateProvider.notifier).addFranchiseFeedback(
                                            context,
                                            ref,
                                            _feedbackDescriptionController.text,
                                          );
                                          Navigator.of(context).pop();
                                        }
                                      },
                                      child: Text("Submit", style: TextStyle(fontWeight: FontWeight.bold)),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          child: Text("Share Your Feedback"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}