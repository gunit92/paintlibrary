import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/modules/Homepage/components/Banner/banner_bottom.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/provider/category_provider.dart';
import 'package:paint_lib/provider/support_request_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/router/delivery_routes.dart';
import 'package:paint_lib/router/franchise_routes.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'HomeAppbar.dart';
import 'components/Banner/S/banner_s_style_1.dart';
import 'components/Banner/S/banner_s_style_5.dart';
import 'components/best_sellers.dart';
import 'components/flash_sale.dart';
import 'components/most_popular.dart';
import 'components/offer_carousel_and_categories.dart';
import 'components/popular_products.dart';

class Homepage extends HookConsumerWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    if (authState.userType == 'admin') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.goNamed(AppRouteAdmin.adminDashboard.name);
      });
    } else if (authState.userType == 'franchise') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.goNamed(AppRouteFranchise.franchiseDashboard.name);
      });
    } else if (authState.userType == 'customer') {
      // No navigation for customer
    } else if (authState.userType == 'delivery') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.goNamed(AppRouteDelivery.deliveryDashboard.name);
      });
    }

    useEffect(() {
      ref.read(categoryStateProvider.notifier).fetchCategory(context);
      return null;
    }, []);
    var categoryList = ref.watch(categoryStateProvider).category ?? [];

    Widget buildScaffold() {
      return Scaffold(
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                TextEditingController nameController = TextEditingController();
                TextEditingController emailController = TextEditingController();
                TextEditingController mobileController = TextEditingController();
                TextEditingController feedbackController = TextEditingController();
                String? selectedUserType;
                List<String> userTypes = ["Customer", "Franchise Owner", "Delivery Boy"];

                return AlertDialog(
                  title: Row(
                    children: [
                      Image.asset(
                        CustomAsset.support_gif,
                        width: 50,
                        height: 50,
                      ),
                      SizedBox(width: 50),
                      Center(child: Text("Contact Support")),
                    ],
                  ),
                  content: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 350,
                          child: TextField(
                            controller: nameController,
                            maxLength: 250,
                            decoration: InputDecoration(
                              labelText: "Name",
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.person),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        DropdownButtonFormField<String>(
                          value: selectedUserType,
                          items: userTypes.map((String type) {
                            return DropdownMenuItem<String>(
                              value: type,
                              child: Text(type),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            selectedUserType = newValue;
                          },
                          decoration: InputDecoration(
                            labelText: "Select User Type",
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.group),
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          width: 350,
                          child: TextField(
                            controller: emailController,
                            maxLength: 250,
                            decoration: InputDecoration(
                              labelText: "Email",
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.email),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          width: 350,
                          child: TextField(
                            controller: mobileController,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            decoration: InputDecoration(
                              labelText: "Mobile Number",
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.phone),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          width: 350,
                          child: TextField(
                            controller: feedbackController,
                            maxLength: 1000,
                            maxLines: 5,
                            decoration: InputDecoration(
                              labelText: "Feedback Description",
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(bottom: 90.0),
                                child: Icon(Icons.feedback),
                              ),
                              contentPadding: EdgeInsets.only(top: 20),
                              alignLabelWithHint: true,
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.email, size: 18),
                                SizedBox(width: 5),
                                Text("E-Mail: info@paintlib.in"),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Icon(Icons.phone, size: 18),
                                SizedBox(width: 5),
                                Text("Mobile: +91-9540087100"),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 12.0),
                                  child: Icon(Icons.location_on, size: 18),
                                ),
                                SizedBox(width: 5),
                                Expanded(
                                  child: Text("Mumbai - Bangalore Highway, behind Hotel Kshitij,\nPune, Maharashtra, India, 411045"),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text("Cancel"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (nameController.text.isEmpty) {
                          Fluttertoast.showToast(msg: "Please enter your name.");
                        } else if (selectedUserType == null) {
                          Fluttertoast.showToast(msg: "Please select a user type.");
                        } else if (emailController.text.isEmpty) {
                          Fluttertoast.showToast(msg: "Please enter your email.");
                        } else if (mobileController.text.isEmpty) {
                          Fluttertoast.showToast(msg: "Please enter your mobile number.");
                        } else if (feedbackController.text.isEmpty) {
                          Fluttertoast.showToast(msg: "Please enter your feedback description.");
                        } else {
                          ref.read(supportRequestStateProvider.notifier).addSupportRequest(
                            context,
                            ref,
                            nameController.text,
                            selectedUserType.toString(),
                            emailController.text,
                            mobileController.text,
                            feedbackController.text,
                          );
                          Navigator.of(context).pop();
                          Fluttertoast.showToast(msg: "Support Request Submitted Successfully");
                        }
                      },
                      child: Text("Submit"),
                    ),
                  ],
                );
              },
            );
          },
          icon: Icon(Icons.support_agent, size: 28),
          label: Text(
            "Help",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    HomeAppbar(0),
                    if (!ResponsiveBreakpoints.of(context).isDesktop)
                      const SizedBox(height: 0.10),
                  ],
                ),
              ),
              const SliverToBoxAdapter(child: OffersCarouselAndCategories()),
              if (categoryList.isNotEmpty)
                SliverToBoxAdapter(child: CuratedCollections(categoryList.first)),
              if (categoryList.isNotEmpty && categoryList.length > 1)
                SliverPadding(
                  padding: const EdgeInsets.symmetric(vertical: 16 * 1.5),
                  sliver: SliverToBoxAdapter(child: FlashSale(categoryList.first)),
                ),
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    SizedBox(
                      height: ResponsiveBreakpoints.of(context).isDesktop ? 400 : 180,
                      width: double.infinity,
                      child: BannerSStyle1(
                        title: "New \narrival",
                        subtitle: "SPECIAL OFFER",
                        discountParcent: 50,
                        press: () {
                          Navigator.pushNamed(context, "onSaleScreenRoute");
                        },
                      ),
                    ),
                    const SizedBox(height: 16 / 4),
                  ],
                ),
              ),
              if (categoryList.isNotEmpty && categoryList.length > 3)
                SliverToBoxAdapter(child: BestSellers(categoryList[1])),
              if (categoryList.isNotEmpty && categoryList.length > 4)
                SliverToBoxAdapter(child: MostPopular(categoryList[2])),
              ResponsiveBreakpoints.of(context).isDesktop
                  ? SliverToBoxAdapter()
                  : SliverToBoxAdapter(
                child: Column(
                  children: [
                    const SizedBox(height: 16 * 1.5),
                    const SizedBox(height: 16 / 4),
                    BannerSStyle5(
                      title: "Black \nfriday",
                      subtitle: "50% Off",
                      bottomText: "Collection".toUpperCase(),
                      press: () {
                        Navigator.pushNamed(context, "onSaleScreenRoute");
                      },
                    ),
                    const SizedBox(height: 16 / 4),
                  ],
                ),
              ),
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    SizedBox(
                      height: ResponsiveBreakpoints.of(context).isDesktop ? 600 : 120,
                      width: double.infinity,
                      child: BannerBottom(
                        title: "Black \nfriday",
                        subtitle: "50% Off",
                        bottomText: "Collection".toUpperCase(),
                        press: () {
                          Navigator.pushNamed(context, "onSaleScreenRoute");
                        },
                      ),
                    ),
                    const SizedBox(height: 16 / 4),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ResponsiveBreakpoints.of(context).isMobile
        ? WillPopScope(
      onWillPop: () async {
        final shouldPop = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Are you sure you want to exit?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  SystemNavigator.pop(); // Close the app
                  Navigator.of(context).pop(true);
                },
                child: Text('OK'),
              ),
            ],
          ),
        );
        return shouldPop ?? false;
      },
      child: buildScaffold(),
    )
        : buildScaffold();
  }
}