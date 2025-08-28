import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/provider/feedback_provider.dart';
import 'package:paint_lib/provider/location_provider.dart';
import 'package:paint_lib/provider/profile_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/router/customer_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/border_container_drawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class customerNavDrawer extends HookConsumerWidget {
  final int index;
  customerNavDrawer({super.key, required this.index});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.read(authStateProvider);
    final franchiseAsyncValue = ref.watch(profileStateProvider);

    LocationModel? selectedOption;
    List<LocationModel>? locationList = ref.watch(locationStateProvider).locationList;

    if (locationList != null && franchiseAsyncValue.franchises?.location != null) {
      locationList.forEach((item) {
        if (item.id == franchiseAsyncValue.franchises!.location!.id) {
          selectedOption = item;
        }
      });
    }

    final TextEditingController firstNameController =
    TextEditingController(text: franchiseAsyncValue.franchises?.firstName);
    final TextEditingController lastNameController =
    TextEditingController(text: franchiseAsyncValue.franchises?.lastName);
    final TextEditingController addressController =
    TextEditingController(text: franchiseAsyncValue.franchises?.address);
    final TextEditingController mobNoController =
    TextEditingController(text: franchiseAsyncValue.franchises?.mobNo);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(profileStateProvider.notifier).fetchCustomerProfile(context, ref);
      });
      return null;
    }, []);

    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 50, end: 200),
      duration: Duration(milliseconds: 500),
      builder: (context, value, child) {
        return Container(
          width: 200,
          decoration: BoxDecoration(
            color: KConstantColors.whiteColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Drawer(
            backgroundColor: Colors.white,
            elevation: 10,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              children: [
                SizedBox(height: 6),
                if (!ResponsiveBreakpoints.of(context).isDesktop)
                  Padding(
                    padding: const EdgeInsets.only(left: 5.0, top: 10.0, right: 5.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Profile Picture, Name, and Edit Icon in One Row
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundImage: AssetImage(CustomAsset.customer),
                            ),
                            SizedBox(width: 10),
                            Text(
                              "${franchiseAsyncValue.franchises?.firstName ?? "N/A"} ${franchiseAsyncValue.franchises?.lastName ?? "N/A"}",
                              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                            ),
                            Spacer(),
                            InkWell(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      title: Text("Edit info"),
                                      content: SizedBox(
                                        height: 500,
                                        width: 100,
                                        child: Column(
                                          children: [
                                            TextFormField(
                                              controller: firstNameController,
                                              decoration: InputDecoration(hintText: "Enter New First Name"),
                                            ),
                                            SizedBox(height: 25),
                                            TextFormField(
                                              controller: lastNameController,
                                              decoration: InputDecoration(hintText: "Enter New Last Name"),
                                            ),
                                            SizedBox(height: 25),
                                            TextFormField(
                                              enabled: false,
                                              decoration: InputDecoration(hintText: franchiseAsyncValue.franchises?.email ?? "N/A"),
                                            ),
                                            SizedBox(height: 25),
                                            TextFormField(
                                              controller: mobNoController,
                                              decoration: InputDecoration(hintText: franchiseAsyncValue.franchises?.mobNo ?? "N/A"),
                                            ),
                                            SizedBox(height: 25),
                                            IgnorePointer(
                                              ignoring: true,
                                              child: DropdownButtonFormField<LocationModel>(
                                                value: locationList != null && locationList.isNotEmpty ? selectedOption : null,
                                                items: locationList?.map((LocationModel option) {
                                                  return DropdownMenuItem<LocationModel>(
                                                    value: option,
                                                    child: Text("${option.area} (${option.pinCode})"),
                                                  );
                                                }).toList() ?? [],
                                                onChanged: locationList != null && locationList.isNotEmpty
                                                    ? (LocationModel? newValue) {
                                                  selectedOption = newValue;
                                                }
                                                    : null,
                                                decoration: InputDecoration(
                                                  hintText: franchiseAsyncValue.franchises?.location != null
                                                      ? "${franchiseAsyncValue.franchises!.location?.area} (${franchiseAsyncValue.franchises!.location?.pinCode})"
                                                      : 'Select A Location',
                                                  border: OutlineInputBorder(),
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 25),
                                            TextFormField(
                                              controller: addressController,
                                              decoration: InputDecoration(hintText: "Enter New Address"),
                                            ),
                                            SizedBox(height: 25),
                                            ElevatedButton(
                                              onPressed: () async {
                                                await ref.read(profileStateProvider.notifier).updateCustomer(
                                                  fName: firstNameController.text,
                                                  lName: lastNameController.text,
                                                  address: addressController.text,
                                                  location: selectedOption!.id.toString(),
                                                  mobNo: mobNoController.text,
                                                  context: context,
                                                  ref: ref,
                                                );
                                                Future.delayed(Duration(milliseconds: 100)).then((value) => {
                                                  ref.read(profileStateProvider.notifier).fetchCustomerProfile(context, ref)
                                                });
                                                Navigator.of(context).pop();
                                              },
                                              child: Text("Submit"),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Icon(Icons.edit, size: 24, color: KConstantColors.primaryColor),
                            ),
                          ],
                        ),
                        // SizedBox(height: 10),
                        // Location and Pincode in a Centered Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "${franchiseAsyncValue.franchises?.location?.area ?? "N/A"}",
                              style: TextStyle(fontSize: 16),
                            ),
                            SizedBox(width: 5),
                            Text(
                              "(${franchiseAsyncValue.franchises?.location?.pinCode ?? "N/A"})",
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Divider(height: 20),
                        SizedBox(height: 10),
                        // Email
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.email,
                              size: 21,
                              color: KConstantColors.primaryColor,
                            ),
                            SizedBox(width: 10),
                            ResponsiveBreakpoints.of(context).isMobile
                                ? Expanded(
                              child: Text(
                                franchiseAsyncValue.franchises?.email ?? "N/A",
                                style: TextStyle(fontSize: 16),
                                softWrap: true,
                                overflow: TextOverflow.visible,
                                maxLines: 2,
                              ),
                            )
                                : Text(
                              franchiseAsyncValue.franchises?.email ?? "N/A",
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        // Phone
                        Row(
                          children: [
                            Icon(Icons.phone, size: 20, color: KConstantColors.primaryColor),
                            SizedBox(width: 10),
                            Text(
                              franchiseAsyncValue.franchises?.mobNo ?? "N/A",
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        // Address
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              CustomAsset.placeHolder,
                              width: 20,
                              height: 20,
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                "${franchiseAsyncValue.franchises?.address ?? "N/A"},\n"
                                    "${franchiseAsyncValue.franchises?.location?.area ?? "N/A"}\n"
                                    "${franchiseAsyncValue.franchises?.location?.pinCode ?? "N/A"}",
                                style: TextStyle(fontSize: 16),
                                softWrap: true,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Divider(height: 20),
                        SizedBox(height: 10),
                        // Feedback Button
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    TextEditingController _feedbackDescriptionController = TextEditingController();
                                    return AlertDialog(
                                      title: Padding(
                                        padding: const EdgeInsets.only(top: 10.0),
                                        child: Center(child: Text("Feedback", style: TextStyle(fontSize: 20))),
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
                                            if (_feedbackDescriptionController.text.trim().isEmpty) {
                                              showDialog(
                                                context: context,
                                                builder: (BuildContext context) {
                                                  return AlertDialog(
                                                    title: Text("Error"),
                                                    content: Text("Please enter feedback."),
                                                    actions: [
                                                      TextButton(
                                                        onPressed: () {
                                                          Navigator.of(context).pop();
                                                        },
                                                        child: Text("OK"),
                                                      ),
                                                    ],
                                                  );
                                                },
                                              );
                                            } else {
                                              ref.read(feedbackStateProvider.notifier).addCustomerFeedback(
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
                          ],
                        ),
                        Divider(height: 20),
                      ],
                    ),
                  ),
                ListTile(
                  title: Text('Homepage', style: KCustomTextStyle.kSemiBold(context, 16)),
                  leading: ContainerDrawer(
                    width: 35,
                    height: 35,
                    selected: index == 0,
                    child: Image.asset(CustomAsset.dashboard, width: 35, height: 35),
                  ),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  selected: index == 0,
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor: KConstantColors.primaryColor.withOpacity(0.6),
                  onTap: () {
                    context.goNamed(AppRouteAdmin.homepage.name);
                  },
                ),
                ListTile(
                  title: Text('My Orders', style: KCustomTextStyle.kSemiBold(context, 16)),
                  leading: ContainerDrawer(
                    width: 35,
                    height: 35,
                    selected: index == 1,
                    child: const Icon(Icons.bar_chart),
                  ),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  selected: index == 1,
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor: KConstantColors.primaryColor.withOpacity(0.6),
                  onTap: () {
                    Navigator.pop(context);
                    if (ResponsiveBreakpoints.of(context).isMobile) {
                      context.pushNamed(AppRouteCustomer.myOrder.name);
                    } else {
                      context.goNamed(AppRouteCustomer.myOrder.name);
                    }
                  },
                ),
                ListTile(
                  title: Text('Subscription plans', style: KCustomTextStyle.kSemiBold(context, 16)),
                  leading: ContainerDrawer(
                    width: 35,
                    height: 35,
                    selected: index == 2,
                    child: const Icon(Icons.format_list_bulleted),
                  ),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  selected: index == 2,
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor: KConstantColors.primaryColor.withOpacity(0.6),
                  onTap: () {
                    Navigator.pop(context);
                    if (ResponsiveBreakpoints.of(context).isMobile) {
                      context.pushNamed(AppRouteCustomer.customerSubscriptionPlans.name);
                    } else {
                      context.goNamed(AppRouteCustomer.customerSubscriptionPlans.name);
                    }
                  },
                ),
                ListTile(
                  title: Text('Subscription History', style: KCustomTextStyle.kSemiBold(context, 16)),
                  leading: ContainerDrawer(
                    width: 35,
                    height: 35,
                    selected: index == 3,
                    child: const Icon(Icons.format_list_bulleted),
                  ),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  selected: index == 3,
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor: KConstantColors.primaryColor.withOpacity(0.6),
                  onTap: () {
                    Navigator.pop(context);
                    if (ResponsiveBreakpoints.of(context).isMobile) {
                      context.pushNamed(AppRouteCustomer.customerSubscriptionHistory.name);
                    } else {
                      context.goNamed(AppRouteCustomer.customerSubscriptionHistory.name);
                    }
                  },
                ),
                ListTile(
                  title: Text('Logout', style: KCustomTextStyle.kSemiBold(context, 16)),
                  leading: ContainerDrawer(
                    width: 35,
                    height: 35,
                    selected: index == 10,
                    child: const Icon(Icons.logout),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    auth.signOut();
                    context.goNamed(AppRouteAdmin.splash.name);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

}
