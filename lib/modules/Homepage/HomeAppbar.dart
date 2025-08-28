import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/modules/auth/customer/activity_customer_login.dart';
import 'package:paint_lib/modules/customer/activity_cart_list.dart';
import 'package:paint_lib/modules/customer/activity_wishing_list.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/provider/feedback_provider.dart';
import 'package:paint_lib/provider/location_provider.dart';
import 'package:paint_lib/provider/product_provider.dart';
import 'package:paint_lib/provider/profile_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/router/customer_routes.dart';
import 'package:paint_lib/widgets/all_login_notifications.dart';
import 'package:paint_lib/widgets/navDrawer/customerNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/font_size.dart';

import '../../provider/notification_provider.dart';

class HomeAppbar extends StatelessWidget {
  HomeAppbar(this.index,{super.key});

  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: ResponsiveBreakpoints.of(context).isMobile
          ? MobileLayout(index) // Render mobile layout
          : ResponsiveBreakpoints.of(context).isTablet
          ? TabletLayout(index) // Render tablet layout
          : DesktopLayout(index), // Render desktop layout
    );
  }
}

class MobileLayout extends HookConsumerWidget {

  int index = 0;

  MobileLayout(this.index);

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    final franchiseAsyncValue = ref.watch(profileStateProvider);
    final isProductPageOpen = useState(false); // 🔥 Track whether ProductByLocation is open

    List<LocationModel>? locationList = ref.watch(locationStateProvider).locationList;
    ValueNotifier<LocationModel?> selectedLocation=useState(null);
    if(authState.isAuthenticated && authState.userType=="customer"){
      useEffect(() {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ref.read(profileStateProvider.notifier).fetchCustomerProfile(context,ref);
        });
        return null;
      }, []);
    }
    return WillPopScope(
      onWillPop: () async {
      if (ResponsiveBreakpoints.of(context).isMobile) {
        // Redirect to homepage on mobile
        context.pushNamed(AppRouteCustomer.homepage.name);
        return false;// Prevent default back behavior
      }  // 👈 Go to drawer
          isProductPageOpen.value = false;


        return true;
  },
      child: SizedBox(


      height: 100,
       child:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: 10),
                Image.asset(
                  CustomAsset.backgroundRemovedLogo,
                  width: 80,
                  height: 45,
                ),
                Spacer(),
                Visibility(
                  visible: authState.isAuthenticated && authState.userType == 'customer',
                  child: InkWell(
                    onTap: () {
                      ResponsiveBreakpoints.of(context).isDesktop
                          ? showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(content: ActivityWishingList());
                        },
                      )
                          : context.pushNamed(AppRouteCustomer.wishlist.name);
                    },
                    child: Icon(Icons.favorite_border, color: KConstantColors.blackColor),
                  ),
                ),
                SizedBox(width: 20),
                Visibility(
                  visible: authState.isAuthenticated && authState.userType == 'customer',
                  child: InkWell(
                    onTap: () {
                      ResponsiveBreakpoints.of(context).isDesktop
                          ? showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(content: ActivityCartList());
                        },
                      )
                          : context.pushNamed(AppRouteCustomer.cart.name);
                    },
                    child: Icon(Icons.shopping_cart, color: KConstantColors.blackColor),
                  ),
                ),
                SizedBox(width: 10),
                Visibility(
                  visible: authState.isAuthenticated,
                  child: Stack(
                    children: [
                      IconButton(
                        onPressed: () {
                          ref.read(notificationStateProvider.notifier).fetchNotification(context, ref);
                          ref.read(notificationStateProvider.notifier).state =
                              ref.read(notificationStateProvider.notifier).state.copyWith(unreadCount: 0);
                          showDialog(
                            context: context,
                            barrierColor: Colors.transparent,
                            builder: (BuildContext context) {
                              return Dialog(child: All_Notification());
                            },
                          );
                        },
                        icon: Icon(Icons.notifications, size: 30),
                      ),
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Consumer(
                          builder: (context, ref, child) {
                            final unreadCount = ref.watch(unreadNotificationCountProvider);
                            return unreadCount > 0
                                ? Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              constraints: BoxConstraints(minWidth: 24, minHeight: 24),
                              child: Text(
                                '$unreadCount',
                                style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                            )
                                : SizedBox();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10),
                authState.isAuthenticated && franchiseAsyncValue.franchises != null
                    ? IconButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          insetPadding: EdgeInsets.zero,
                          contentPadding: EdgeInsets.zero,
                          alignment: Alignment.centerRight,
                          content: SizedBox(width: 300, child: customerNavDrawer(index: index)),
                        );
                      },
                    );
                  },
                  icon: Icon(Icons.menu),
                )
                    : ElevatedButton(
                  onPressed: () {
                    if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            insetPadding: EdgeInsets.zero,
                            alignment: Alignment.centerRight,
                            content: SizedBox(width: 400, child: ActivityCustomerLogin()),
                          );
                        },
                      );
                    } else {
                      context.pushNamed(AppRouteCustomer.customerLogin.name);
                    }
                  },
                  child: Text(
                    'Login',
                    style: TextStyle(
                      color: KConstantColors.blackColor,
                      fontSize: FontSize.kNormal18,
                    ),
                  ),
                ),
                SizedBox(width: 5),
              ],
            ),

            // ✅ Inserted Desktop Header Row Below (same code, reused as-is)
            if (!ResponsiveBreakpoints.of(context).isDesktop)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          context.go('/homepage');
                        },
                        child: Text("Home",
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                      ),
                      SizedBox(width: 10,),
                      InkWell(
                        onTap: () {
                          context.goNamed(AppRouteAdmin.AboutUs.name);
                        },
                        child: Text("About Us",
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                      ),

                      InkWell(
                        onTap: () {
                          // 👇 Show popup dialog on mobile tap
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                                contentPadding: const EdgeInsets.all(16),
                                content: SizedBox(
                                  width: double.maxFinite,
                                  child: locationList != null
                                      ? SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: locationList.map((LocationModel option) {
                                        return InkWell(
                                          onTap: () {
                                            selectedLocation.value = option;
                                            isProductPageOpen.value = true; // ✅ mark product page as open
                                            ref.read(productStateProvider.notifier)
                                                .fetchProductsByLocation(context, option.id.toString());
                                            context.goNamed(AppRouteAdmin.productByLocation.name, extra: option);
                                            Navigator.of(context).pop(); // close dialog
                                          },

                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                            child: Text(
                                              "${option.city} - ${option.area}",
                                              style: const TextStyle(fontSize: 16),
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  )
                                      : const Text(
                                    "Paintlib Outlet is coming soon!",
                                    style: TextStyle(fontSize: 16),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        child: _menuItem('PaintLib Outlets'),
                      ),

                      InkWell(
                        onTap: () {
                          context.goNamed(AppRouteAdmin.newArrivals.name);
                        },
                        child: Text("New Arrivals",
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        )

    ));
  }

  Widget _menuItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Text(
        title,
        style: TextStyle(
          color: KConstantColors.blackColor,
           fontSize:16,
        ),
      ),
    );
  }
}



  void _showProfilePopup(
      BuildContext context,
      FranchiseModel franchiseModel,
      WidgetRef ref
      ) {
    ref.read(locationStateProvider.notifier).getActiveLocation(context);
    LocationModel? selectedOption;

    final TextEditingController firstNameController =
    TextEditingController(text: franchiseModel.firstName);
    final TextEditingController lastNameController =
    TextEditingController(text: franchiseModel.lastName);
    // final TextEditingController locationController =
    // TextEditingController(text: franchiseModel.location?.area);
    final TextEditingController addressController =
    TextEditingController(text: franchiseModel.location?.streetLocation);
    final TextEditingController mobNoController =
    TextEditingController(text: franchiseModel.mobNo);

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.only(top: 25, right: 20),
          contentPadding: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
          backgroundColor: Colors.white,
          alignment: Alignment.topRight,
          content: Container(
              width: 400,
              height: 330,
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
                        style: TextStyle(
                            fontSize: 25, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      // InkWell(child: Icon(Icons.edit))
                      InkWell(
                          onTap: (){
                            final locationP = ref.watch(locationStateProvider);
                            final locationList =locationP.locationList;
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return Dialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  child: Container(
                                    width: 400,
                                    padding: EdgeInsets.all(16.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          "Edit info",
                                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                        ),
                                        SizedBox(height: 16.0),
                                        TextFormField(
                                          controller: firstNameController,
                                          decoration: InputDecoration(
                                            hintText: "Enter New First Name",
                                            hintStyle: TextStyle(fontSize: 16),
                                          ),
                                        ),
                                        SizedBox(height: 16.0),
                                        TextFormField(
                                          controller: lastNameController,
                                          decoration: InputDecoration(
                                            hintText: "Enter New Last Name",
                                            hintStyle: TextStyle(fontSize: 16),
                                          ),
                                        ),
                                        SizedBox(height: 16.0),
                                        TextFormField(
                                          enabled: false,
                                          decoration: InputDecoration(
                                            hintText: franchiseModel.email ?? "N/A",
                                            hintStyle: TextStyle(fontSize: 16),
                                          ),
                                        ),
                                        SizedBox(height: 16.0),
                                        TextFormField(
                                          controller: mobNoController,
                                          decoration: InputDecoration(
                                            hintText: franchiseModel.mobNo ?? "N/A",
                                            hintStyle: TextStyle(fontSize: 16),
                                          ),
                                        ),
                                        SizedBox(height: 16.0),
                                        if (locationList != null)
                                          IgnorePointer(
                                            ignoring:true,
                                            child: DropdownButtonFormField<LocationModel>(
                                              value: selectedOption,
                                              decoration: InputDecoration(
                                                hintText: franchiseModel.location != null
                                                    ? "${franchiseModel.location?.area.toString()} (${franchiseModel.location?.pinCode})"
                                                    : 'Select A Location',
                                                hintStyle: TextStyle(fontSize: 16),
                                                border: OutlineInputBorder(),
                                              ),
                                              items: locationList.map((LocationModel option) {
                                                return DropdownMenuItem<LocationModel>(
                                                  value: option,
                                                  child: Text(option.area.toString()),
                                                );
                                              }).toList(),
                                              onChanged: (LocationModel? newValue) {
                                                selectedOption = newValue;
                                              },
                                            ),
                                          ),
                                        SizedBox(height: 16.0),
                                        TextFormField(
                                          controller: addressController,
                                          decoration: InputDecoration(
                                            hintText: "Enter New Address",
                                            hintStyle: TextStyle(fontSize: 16.0),
                                          ),
                                        ),
                                        SizedBox(height: 16.0),
                                        ElevatedButton(
                                          onPressed: () async {
                                            await ref
                                                .read(profileStateProvider.notifier)
                                                .updateCustomer(
                                              fName: firstNameController.text,
                                              lName: lastNameController.text,
                                              address: addressController.text,
                                              location: selectedOption?.id.toString() ?? '',
                                              mobNo: mobNoController.text,
                                              context: context,
                                              ref: ref,
                                            );
                                            Navigator.of(context).pop(); // Close dialog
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
                          child: Icon(Icons.edit)
                      )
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
                      Icon(Icons.phone,
                          size: 25, color: KConstantColors.primaryColor),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        franchiseModel.mobNo ?? "N/A",
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.email,
                          size: 25, color: KConstantColors.primaryColor),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        franchiseModel.email ?? "N/A",
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),

                  SizedBox(height: 15),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 5.0),
                        child: Image.asset(
                          CustomAsset.placeHolder,
                          width: 30,
                          height: 30,
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Flexible(
                        child: Text(
                          franchiseModel.address.toString(),
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  Divider(height: 20,),
                  Spacer(),
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              TextEditingController _feedbackDescriptionController = TextEditingController();
                              return AlertDialog(
                                title: Padding(
                                  padding: const EdgeInsets.only(top: 10.0, bottom: 10),
                                  child: Center(
                                    child: Text("Feedback", style: TextStyle(fontSize: 20)),
                                  ),
                                ),
                                content: Container(
                                  width: 300,
                                  height: 120,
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
                                        Fluttertoast.showToast(
                                            msg: "Please enter feedback",
                                            toastLength: Toast.LENGTH_SHORT,
                                            gravity: ToastGravity.BOTTOM,
                                            backgroundColor: Colors.red,
                                            textColor: Colors.white,
                                            fontSize: 16.0,
                                            timeInSecForIosWeb: 5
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
                        child: Text("Share your Feedback"),
                      ),
                    ],
                  ),

                  SizedBox(height: 25,),
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          ref.read(authStateProvider).signOut();
                          Navigator.of(context).pop();
                        },
                        child: Text(
                          'Logout',
                          style: TextStyle(
                            color: KConstantColors.blackColor,
                            fontSize: FontSize.kXLarge,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              )),
        );
      },
    );
  }


class TabletLayout extends HookConsumerWidget {

  int index = 0;

  TabletLayout(this.index);

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    ValueNotifier<Offset> _tapPosition = useState(Offset.zero);

    final authState = ref.watch(authStateProvider);
    List<LocationModel>? locationList = ref.watch(locationStateProvider).locationList;
    ValueNotifier<LocationModel?> selectedLocation=useState(null);

    useEffect(() {
      if(authState.isAuthenticated && authState.userType=="customer") {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ref.read(profileStateProvider.notifier).fetchCustomerProfile(
              context, ref);
        });
      }

      ref.read(locationStateProvider.notifier).getActiveLocation(context);

      return null;
    }, []);
    return SizedBox(
      height: 80,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(width: 10),
          Image.asset(
            CustomAsset.backgroundRemovedLogo,
            width: 80,
            height: 60,
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                  onTap: (){
                    context.goNamed(AppRouteAdmin.homepage.name);
                  },
                  child: _menuItem('Home')),
              InkWell(
                  onTap: (){
                    context.goNamed(AppRouteAdmin.AboutUs.name);
                  },
                  child: _menuItem('About Us')),
              GestureDetector(
                onTapDown: (TapDownDetails details){
                  _tapPosition.value = details.globalPosition;
                  print(_tapPosition.value);
                },
                child: InkWell(
                    onHover:(hovering) {
                      print("This is in hover");
                      if(hovering){
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return Stack(
                              children: [
                                Positioned(
                                  left: _tapPosition.value.dx +270, // X-axis position of cursor
                                  top: _tapPosition.value.dy + 70, // Y-axis + 20px offset below
                                  child: Material(
                                    color: Colors.transparent,
                                    child: Container(
                                      width: 250,
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(8),
                                        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 5)],
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          // SizedBox(height: 8),
                                          if(locationList!=null)
                                            ...locationList.map((LocationModel option) {
                                              return InkWell(
                                                // onHover: (isHovering){
                                                //   print(isHovering);
                                                //   print(option.id);
                                                // },
                                                onTap: (){
                                                  selectedLocation.value=option;
                                                  ref
                                                      .read(productStateProvider.notifier)
                                                      .fetchProductsByLocation(context, option.id.toString());
                                                  context.goNamed(AppRouteAdmin.productByLocation.name,extra:option );
                                                  Navigator.of(context).pop();
                                                },
                                                child: Container(
                                                  width: 240,
                                                  padding: EdgeInsets.symmetric(vertical: 6),
                                                  decoration: BoxDecoration(
                                                    // border: Border(
                                                    //   bottom: BorderSide(
                                                    //     color:selectedLocation.value==option.id ?KConstantColors.grey:Colors.transparent,
                                                    //     width: 1, // Adjust the width of the border as needed
                                                    //
                                                    //   )
                                                    // )
                                                  ),
                                                  child: Text(
                                                      "${option.city.toString()} - ${option.area.toString()}"),
                                                ),
                                              );
                                            }).toList(),
                                          if(locationList==null)
                                            Text(
                                              "Paintlib Outlet is coming soon!",
                                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                            ),
                                          SizedBox(height: 12),
                                          // TextButton(
                                          //   onPressed: () {
                                          //     Navigator.of(context).pop(); // Close the popup
                                          //   },
                                          //   child: Text("Close"),
                                          // ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      }
                    },
                    onTap: (){},
                    child: _menuItem('PaintLib Outlets')),
              ),
              // InkWell(
              //   onTap: (){
              //     context.pushNamed(AppRouteAdmin.PaintingByCategory.name);
              //   },
              //     child: _menuItem('Products')),
              // _menuItem('Categories'),
              InkWell(
                  onTap: (){
                    context.pushNamed(AppRouteAdmin.newArrivals.name,);
                  },
                  child: _menuItem('New Arrivals')),
              _menuItem('Contact Us'),
            ],
          ),
          Icon(Icons.search, color: KConstantColors.blackColor),
          SizedBox(width: 30),
          Icon(Icons.shopping_cart, color: KConstantColors.blackColor),
          SizedBox(width: 30),
          ElevatedButton(
            onPressed: () {
              if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      insetPadding: EdgeInsets.zero,
                      alignment: Alignment.centerRight,
                      content: SizedBox(width: 400, child: ActivityCustomerLogin()),
                    );
                  },
                );
              } else {
                context.pushNamed(AppRouteCustomer.customerLogin.name);
              }
            },
            child: Text(
              'Login',
              style: TextStyle(
                color: KConstantColors.blackColor,
                fontSize: FontSize.kNormal18,
              ),
            ),
          ),
          SizedBox(width: 5),
        ],
      ),
    );
  }

  Widget _menuItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Text(
        title,
        style: TextStyle(
          color: KConstantColors.blackColor,
          fontSize: FontSize.kNormal18,
        ),
      ),
    );
  }
}

class DesktopLayout extends HookConsumerWidget {

  int index = 0;

  DesktopLayout(this.index);


  @override
  Widget build(BuildContext context,WidgetRef ref) {
    ValueNotifier<Offset> _tapPosition = useState(Offset.zero);

    final authState = ref.watch(authStateProvider);
    final franchiseAsyncValue = ref.watch(profileStateProvider);
    List<LocationModel>? locationList = ref.watch(locationStateProvider).locationList;
    ValueNotifier<LocationModel?> selectedLocation=useState(null);

    print("------------this is auth state"+authState.isAuthenticated.toString());
    print(authState.userType);
      useEffect(() {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if(authState.isAuthenticated && authState.userType=="customer") {
            ref.read(profileStateProvider.notifier).fetchCustomerProfile(context, ref);
          }
        });

        ref.read(locationStateProvider.notifier).getActiveLocation(context);

        return null;
      }, []);
    return SizedBox(
      height: 80,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(width: 10),
          Image.asset(
            CustomAsset.backgroundRemovedLogo,
            width: 80,
            height: 60,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: (){
                  context.go('/homepage');
                },
              child:_menuItem('Home')),
              InkWell(
                  onTap: (){
                    context.goNamed(AppRouteAdmin.AboutUs.name);
                  },
                  child: _menuItem('About Us')),
              GestureDetector(
                onTapDown: (TapDownDetails details){
                  _tapPosition.value = details.globalPosition;
                  print(_tapPosition.value);
                },
                child: InkWell(
                  onHover:(hovering) {
                    print("This is in hover");
                      if(hovering){
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return Stack(
                              children: [
                                Positioned(
                                  left: _tapPosition.value.dx +270, // X-axis position of cursor
                                  top: _tapPosition.value.dy + 70, // Y-axis + 20px offset below
                                  child: Material(
                                    color: Colors.transparent,
                                    child: Container(
                                      width: 250,
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(8),
                                        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 5)],
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          // SizedBox(height: 8),
                                          if(locationList!=null)
                                          ...locationList.map((LocationModel option) {
                                            return InkWell(
                                              // onHover: (isHovering){
                                              //   print(isHovering);
                                              //   print(option.id);
                                              // },
                                              onTap: (){
                                                selectedLocation.value=option;
                                                ref
                                                    .read(productStateProvider.notifier)
                                                    .fetchProductsByLocation(context, option.id.toString());
                                                context.goNamed(AppRouteAdmin.productByLocation.name,extra:option );
                                                Navigator.of(context).pop();
                                              },
                                              child: Container(
                                                width: 240,
                                                padding: EdgeInsets.symmetric(vertical: 6),
                                                decoration: BoxDecoration(
                                                  // border: Border(
                                                  //   bottom: BorderSide(
                                                  //     color:selectedLocation.value==option.id ?KConstantColors.grey:Colors.transparent,
                                                  //     width: 1, // Adjust the width of the border as needed
                                                  //
                                                  //   )
                                                  // )
                                                ),
                                                child: Text(
                                                    "${option.city.toString()} - ${option.area.toString()}"),
                                              ),
                                            );
                                          }).toList(),
                                          if(locationList==null)
                                            Text(
                                              "Paintlib Outlet is coming soon!",
                                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                            ),
                                            SizedBox(height: 12),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      }
                  },
                    onTap: (){},
                    child: _menuItem('PaintLib Outlets')),
              ),
              // InkWell(
              //   onTap: (){
              //     context.pushNamed(AppRouteAdmin.PaintingByCategory.name);
              //   },
              //     child: _menuItem('Products')),
              // _menuItem('Categories'),
              InkWell(
                onTap: (){
                  context.goNamed(AppRouteAdmin.newArrivals.name,);
                },
                  child: _menuItem('New Arrivals')),
              // InkWell(
              //   onTap: (){
              //     context.pushNamed(AppRouteFranchise.franchiseLogin.name);
              //
              //   },
              //     child: _menuItem('Franchise')),
              // _menuItem('Contact Us'),
            ],
          ),
          Spacer(),

          // Icon(Icons.search, color: KConstantColors.blackColor),
          SizedBox(width: 10),
          Visibility(
            visible: authState.isAuthenticated && authState.userType=='customer',
            child: InkWell(
                onTap: (){
                  // context.pushNamed(AppRouteCustomer.cart.name);
                  showDialog(context: context, builder: (BuildContext context) {
                    return AlertDialog(
                        shape: RoundedRectangleBorder(),
                        contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                        insetPadding: EdgeInsets.symmetric(horizontal: 0,vertical: 0),
                        alignment: Alignment.centerRight,
                        content: ActivityWishingList());
                  },);
                },
                child: Icon(Icons.favorite_border, color: KConstantColors.blackColor)),
          ),
          SizedBox(width: 20),
          Visibility(
            visible: authState.isAuthenticated && authState.userType=='customer',
            child: InkWell(
                onTap: (){
                  // context.pushNamed(AppRouteCustomer.cart.name);
                  showDialog(context: context, builder: (BuildContext context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                      insetPadding: EdgeInsets.symmetric(horizontal: 0,vertical: 0),
                      alignment: Alignment.centerRight,
                        content: ActivityCartList());
                  },);
                },
                child: Icon(Icons.shopping_cart, color: KConstantColors.blackColor)),
          ),
          SizedBox(width: 10),
          Visibility(
            visible: authState.isAuthenticated,
            child: IconButton(
                onPressed: (){
                  showDialog(
                    context: context,
                    barrierColor: Colors.transparent,
                    builder: (BuildContext context) {
                      return Dialog(
                          elevation: 8,
                          insetPadding: EdgeInsets.only(
                            top: ResponsiveBreakpoints.of(context).isDesktop ? AppBar().preferredSize.height + 10 : 0,
                            right: ResponsiveBreakpoints.of(context).isDesktop ?  100 : 0, // Align to the right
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
          ),
          SizedBox(width: 10),

          authState.isAuthenticated && franchiseAsyncValue.franchises!=null?
          InkWell(
            onTap: (){
              _showProfilePopup(context, franchiseAsyncValue.franchises!,ref);
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(franchiseAsyncValue.franchises!.firstName!+" "+franchiseAsyncValue.franchises!.lastName!,style: TextStyle(fontWeight: FontWeight.w600,fontSize: FontSize.kNormal18),),
                    if(franchiseAsyncValue.franchises!.location != null)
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
                IconButton(onPressed: (){
                  showDialog(context: context, builder: (BuildContext context) {
                    return AlertDialog(
                      insetPadding: EdgeInsets.zero,
                      contentPadding: EdgeInsets.zero,
                      alignment: Alignment.centerRight,
                      content: SizedBox(width: 300, child: customerNavDrawer(index: index)),
                    );
                  }, );
                },
                  icon: Icon(Icons.menu),
                )
              ],
            ),
          )
              :ElevatedButton(
            onPressed: () {
              if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      insetPadding: EdgeInsets.zero,
                      alignment: Alignment.centerRight,
                      content: SizedBox(width: 400, child: ActivityCustomerLogin()),
                    );
                  },
                );
              } else {
                context.pushNamed(AppRouteCustomer.customerLogin.name);
              }
            },
            child: Text(
              'Login',
              style: TextStyle(
                color: KConstantColors.blackColor,
                fontSize: FontSize.kNormal18,
              ),
            ),
          ),

          SizedBox(width: 5),
        ],
      ),
    );
  }

  Widget _menuItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Text(
        title,
        style: TextStyle(
          color: KConstantColors.blackColor,
          fontSize: FontSize.kNormal18,
        ),
      ),
    );
  }


  void _showProfilePopup(
      BuildContext context,
      FranchiseModel franchiseModel,
      WidgetRef ref
      ) {
    ref.read(locationStateProvider.notifier).getActiveLocation(context);
    LocationModel? selectedOption;

    final TextEditingController firstNameController =
    TextEditingController(text: franchiseModel.firstName);
    final TextEditingController lastNameController =
    TextEditingController(text: franchiseModel.lastName);
    final TextEditingController addressController =
    TextEditingController(text: franchiseModel.address);
    final TextEditingController mobNoController =
    TextEditingController(text: franchiseModel.mobNo);

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.only(top: 25, right: 20),
          contentPadding: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
          backgroundColor: Colors.white,
          alignment: Alignment.topRight,
          content: Container(
              width: 400,
              height: 330,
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
                        style: TextStyle(
                            fontSize: 25, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      // InkWell(child: Icon(Icons.edit))
                      InkWell(
                        onTap: () {
                          final locationP = ref.watch(locationStateProvider);
                          final locationList = locationP.locationList;
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return Dialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Container(
                                  width: 400,
                                  padding: EdgeInsets.all(16.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      // Heading
                                      Text(
                                        "Update Profile",
                                        style: TextStyle(
                                          fontSize: 18, // Unified font size for heading
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 16.0),
                                      // First Name
                                      TextFormField(
                                        controller: firstNameController,
                                        decoration: InputDecoration(
                                          hintText: "Enter New First Name",
                                          hintStyle: TextStyle(fontSize: 16), // Set font size
                                        ),
                                      ),
                                      SizedBox(height: 16.0),
                                      // Last Name
                                      TextFormField(
                                        controller: lastNameController,
                                        decoration: InputDecoration(
                                          hintText: "Enter New Last Name",
                                          hintStyle: TextStyle(fontSize: 16), // Set font size
                                        ),
                                      ),
                                      SizedBox(height: 16.0),
                                      // Email (read-only)
                                      TextFormField(
                                        enabled: false,
                                        decoration: InputDecoration(
                                          hintText: franchiseModel.email ?? "N/A",
                                          hintStyle: TextStyle(fontSize: 16), // Set font size
                                        ),
                                      ),
                                      SizedBox(height: 16.0),
                                      // Mobile Number
                                      TextFormField(
                                        controller: mobNoController,
                                        decoration: InputDecoration(
                                          hintText: franchiseModel.mobNo ?? "N/A",
                                          hintStyle: TextStyle(fontSize: 16), // Set font size
                                        ),
                                      ),
                                      SizedBox(height: 16.0),
                                      // Location Dropdown
                                      if (locationList != null)
                                        IgnorePointer(
                                          ignoring:true,
                                          child: DropdownButtonFormField<LocationModel>(
                                            value: selectedOption,
                                            decoration: InputDecoration(
                                              hintText: franchiseModel.location != null
                                                  ? "${franchiseModel.location?.area.toString()} (${franchiseModel.location?.pinCode})"
                                                  : 'Select A Location',
                                              hintStyle: TextStyle(fontSize: 16), // Set font size
                                              border: OutlineInputBorder(),
                                            ),
                                            items: locationList.map((LocationModel option) {
                                              return DropdownMenuItem<LocationModel>(
                                                value: option,
                                                child: Text(option.area.toString(), style: TextStyle(fontSize: 16)), // Set font size
                                              );
                                            }).toList(),
                                            onChanged: (LocationModel? newValue) {
                                              selectedOption = newValue;
                                            },
                                          ),
                                        ),
                                      SizedBox(height: 16.0),
                                      // Address
                                      TextFormField(
                                        controller: addressController,
                                        decoration: InputDecoration(
                                          hintText: "Enter New Address",
                                          hintStyle: TextStyle(fontSize: 16), // Set font size
                                        ),
                                      ),
                                      SizedBox(height: 16.0),
                                      // Submit Button
                                      ElevatedButton(
                                        onPressed: () async {
                                          await ref.read(profileStateProvider.notifier).updateCustomer(
                                            fName: firstNameController.text,
                                            lName: lastNameController.text,
                                            address: addressController.text,
                                            location: selectedOption?.id.toString() ?? '',
                                            mobNo: mobNoController.text,
                                            context: context,
                                            ref: ref,
                                          );
                                            ref.read(profileStateProvider.notifier).fetchCustomerProfile(context, ref);
                                          Navigator.of(context).pop();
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
                        child: Icon(Icons.edit),
                      )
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
                      Icon(Icons.phone,
                          size: 25, color: KConstantColors.primaryColor),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        franchiseModel.mobNo ?? "N/A",
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.email,
                          size: 25, color: KConstantColors.primaryColor),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        franchiseModel.email ?? "N/A",
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),

                  SizedBox(height: 15),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 5.0),
                        child: Image.asset(
                          CustomAsset.placeHolder,
                          width: 30,
                          height: 30,
                        ),
                      ),
                      SizedBox(width: 10,),
                      Flexible(
                        child: Text(
                          franchiseModel.address.toString(),
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  Divider(height: 20,),
                  Spacer(),
          Row(
            children: [
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      TextEditingController _feedbackDescriptionController = TextEditingController();
                      return AlertDialog(
                        title: Padding(
                          padding: const EdgeInsets.only(top: 10.0, bottom: 10),
                          child: Center(
                            child: Text("Feedback", style: TextStyle(fontSize: 20)),
                          ),
                        ),
                        content: Container(
                          width: 300,
                          height: 120,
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
                                Fluttertoast.showToast(
                                  msg: "Please enter feedback",
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.BOTTOM,
                                  backgroundColor: Colors.red,
                                  textColor: Colors.white,
                                  fontSize: 16.0,
                                  timeInSecForIosWeb: 5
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
                child: Text("Share your Feedback"),
              ),
            ],
          ),

          SizedBox(height: 25,),
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          ref.read(authStateProvider).signOut();
                          Navigator.of(context).pop();
                        },
                        child: Text(
                          'Logout',
                          style: TextStyle(
                            color: KConstantColors.blackColor,
                            fontSize: FontSize.kXLarge,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              )),
        );
      },
    );
  }
}