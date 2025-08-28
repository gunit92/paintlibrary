import 'package:go_router/go_router.dart';
import 'package:paint_lib/core/data/models/orders_model.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/modules/admin/activity_admin_category.dart';
import 'package:paint_lib/modules/auth/franchise/activity_franchise_login.dart';
import 'package:paint_lib/modules/auth/franchise/activity_franchise_otp.dart';
import 'package:paint_lib/modules/auth/franchise/activity_franchise_signup.dart';
import 'package:paint_lib/modules/dashboard/franchise/activity_franchise_dashboard.dart';
import 'package:paint_lib/modules/franchise/activity_franchise_all_orders.dart';
import 'package:paint_lib/modules/franchise/activity_franchise_customer.dart';
import 'package:paint_lib/modules/franchise/activity_franchise_delivery_boys.dart';
import 'package:paint_lib/modules/franchise/activity_franchise_feedback_list.dart';
import 'package:paint_lib/modules/franchise/activity_franchise_orders_details.dart';
import 'package:paint_lib/modules/franchise/activity_franchise_owner_details.dart';
import 'package:paint_lib/modules/franchise/activity_franchise_product_details.dart';
import 'package:paint_lib/modules/franchise/activity_franchise_product_list.dart';
import 'package:paint_lib/modules/franchise/activity_franchise_returned_orders.dart';
import 'package:paint_lib/modules/franchise/activity_franchise_returned_orders_details.dart';
import 'package:paint_lib/modules/franchise/activity_franchise_trending_reports.dart';
import 'package:paint_lib/modules/location/admin/activity_admin_location.dart';
import 'custom_transition.dart';

enum AppRouteFranchise {
  franchiseLogin,
  franchiseSignup,
  franchiseOtp,
  franchiseDashboard,
  franchiseLocation,
  franchiseCategory,
  franchiseCustomer,
  personalDetails,
  franchiseDeliveryBoys,
  franchiseProductList,
  franchiseProductDetails,
  franchiseAllOrders,
  franchiseOrdersDetails,
  franchiseFeedbacks,
  franchiseReturnedOrders,
  franchiseReturnedOrdersDetails,
  franchiseTrendingReports,
}

List<GoRoute> franchiseRoutes = [
  // GoRoute(
  //   path: '/${AppRouteFranchise.splash.name}',
  //   name: AppRouteFranchise.splash.name,
  //   builder: (context, state) => const SplashScreen(),
  // ),
  // GoRoute(
  //   path: '/${AppRouteFranchise.choose.name}',
  //   name: AppRouteFranchise.choose.name,
  //   builder: (context, state) => const ActivityChooseType(),
  // ),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseLogin.name}',
    name: AppRouteFranchise.franchiseLogin.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityFranchiseLogin(),
    ),
  ),

  GoRoute(
    path: '/${AppRouteFranchise.franchiseSignup.name}',
    name: AppRouteFranchise.franchiseSignup.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityFranchiseSignup(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseOtp.name}',
    name: AppRouteFranchise.franchiseOtp.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityFranchiseOtp(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseDashboard.name}',
    name: AppRouteFranchise.franchiseDashboard.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: const ActivityFranchiseDashboard(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseLocation.name}',
    name: AppRouteFranchise.franchiseLocation.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminLocation(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseCategory.name}',
    name: AppRouteFranchise.franchiseCategory.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminCategory(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseCustomer.name}',
    name: AppRouteFranchise.franchiseCustomer.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityFranchiseCustomerList(),
    ),
  ),
  GoRoute(
      path: '/${AppRouteFranchise.personalDetails.name}',
      name: AppRouteFranchise.personalDetails.name,
      pageBuilder: (context, state) => customTransitionPage(
            context: context,
            state: state,
            child: ActivityFranchiseOwnerDetails(),
          )),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseDeliveryBoys.name}',
    name: AppRouteFranchise.franchiseDeliveryBoys.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityFranchiseDeliveryBoyList(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseProductList.name}',
    name: AppRouteFranchise.franchiseProductList.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityFranchiseProductList(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseProductDetails.name}/:id',
    name: AppRouteFranchise.franchiseProductDetails.name,
    builder: (context, state) {
      final product = ProductsModel(
        id: state.pathParameters['id'] ?? "NA",
        productId: state.pathParameters['id'] ?? "NA",
        title: state.pathParameters['title'] ?? "NA",
        paintingType: state.pathParameters['id'] ?? "NA",
        canvaType: state.pathParameters['id'] ?? "NA",
        size: state.pathParameters['id'] ?? "NA",
        frameType: state.pathParameters['id'] ?? "NA",
        supplier: state.pathParameters['id'] ?? "NA",
        originalPrice: 0,
        discount: 0,
        totalPrice: 9,
        description: "NA",
        purchaseDate: DateTime.now(),
        sourceCountry: "NA",
        sourceCode: "NA",
        artist: "NA",
        remark: "NA",
        paintingSet: "NA",
        quantity: 0,
        status: false,
        isDeleted: false,
      );
      final productId = state.pathParameters['id']!;
      return ActivityFranchiseProductDetails(
        product: product,
      );
    },
  ),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseAllOrders.name}',
    name: AppRouteFranchise.franchiseAllOrders.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityFranchiseAllOrders(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseOrdersDetails.name}',
    name: AppRouteFranchise.franchiseOrdersDetails.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityFranchiseOrdersDetails(orders: state.extra as OrdersModel),
    ),
  ),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseFeedbacks.name}',
    name: AppRouteFranchise.franchiseFeedbacks.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityFranchiseFeedbackList(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseReturnedOrders.name}',
    name: AppRouteFranchise.franchiseReturnedOrders.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityFranchiseReturnedOrders(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseReturnedOrdersDetails.name}',
    name: AppRouteFranchise.franchiseReturnedOrdersDetails.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityFranchiseReturnedOrdersDetails(orders: state.extra as OrdersModel),
    ),
  ),
  GoRoute(
    path: '/${AppRouteFranchise.franchiseTrendingReports.name}',
    name: AppRouteFranchise.franchiseTrendingReports.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityFranchiseTrendingReports(),
    ),
  ),
];
