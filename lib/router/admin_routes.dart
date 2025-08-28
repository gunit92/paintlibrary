import 'package:go_router/go_router.dart';
import 'package:paint_lib/core/data/models/category_model.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/core/data/models/orders_model.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/modules/Homepage/activity_payment_policy.dart';
import 'package:paint_lib/modules/Homepage/activity_privacy_policy.dart';
import 'package:paint_lib/modules/Homepage/activity_refund.dart';
import 'package:paint_lib/modules/Homepage/activity_shipping.dart';
import 'package:paint_lib/modules/Homepage/activity_t_and_c.dart';
import 'package:paint_lib/modules/Homepage/home_page.dart';
import 'package:paint_lib/modules/Homepage/new_arrival.dart';
import 'package:paint_lib/modules/Homepage/painting_by_category.dart';
import 'package:paint_lib/modules/Homepage/painting_details.dart';
import 'package:paint_lib/modules/activity_choose_type.dart';
import 'package:paint_lib/modules/admin/activity_admin_add_product.dart';
import 'package:paint_lib/modules/admin/activity_admin_all_orders.dart';
import 'package:paint_lib/modules/admin/activity_admin_category.dart';
import 'package:paint_lib/modules/admin/activity_admin_orders_details.dart';
import 'package:paint_lib/modules/admin/activity_admin_product_details.dart';
import 'package:paint_lib/modules/admin/activity_admin_product_list.dart';
import 'package:paint_lib/modules/admin/activity_admin_returned_orders.dart';
import 'package:paint_lib/modules/admin/activity_admin_returned_orders_details.dart';
import 'package:paint_lib/modules/admin/activity_admin_trending_reports.dart';
import 'package:paint_lib/modules/admin/activity_admin_view_deposit.dart';
import 'package:paint_lib/modules/admin/activity_all_subscribed_users.dart';
import 'package:paint_lib/modules/admin/activity_all_subscription_list.dart';
import 'package:paint_lib/modules/admin/activity_delivery_boy_list.dart';
import 'package:paint_lib/modules/admin/activity_feedback_list.dart';
import 'package:paint_lib/modules/admin/activity_franchise_details.dart';
import 'package:paint_lib/modules/admin/activity_owner_list.dart';
import 'package:paint_lib/modules/admin/activity_support_request_list.dart';
import 'package:paint_lib/modules/admin/activity_update_products.dart';
import 'package:paint_lib/modules/auth/admin/activity_admin_login.dart';
import 'package:paint_lib/modules/auth/admin/activity_admin_otp.dart';
import 'package:paint_lib/modules/admin/activity_customer_list.dart';
import 'package:paint_lib/modules/dashboard/admin/activity_admin_dashboard.dart';
import 'package:paint_lib/modules/location/admin/activity_add_location.dart';
import 'package:paint_lib/modules/location/admin/activity_admin_location.dart';
import 'package:paint_lib/modules/splash_screen.dart';
import '../modules/Homepage/AboutUs_page.dart';
import 'custom_transition.dart';

enum AppRouteAdmin {
  homepage,
  AboutUs,
  tAndC,
  shipping,
  privacyPolicy,
  paymentPolicy,
  refund,
  paintingDetails,
  PaintingByCategory,
  productByLocation,
  newArrivals,
  splash,
  choose,
  adminLogin,
  adminOtp,
  adminDashboard,
  adminLocation,
  addLocation,
  adminCategory,
  adminOwner,
  adminCustomer,
  adminDelivery,
  adminFeedbacks,
  addProducts,
  productList,
  productDetails,
  franchiseProfileDetails,
  updateProducts,
  subscriptionList,
  subscribedUsers,
  allOrders,
  ordersDetails,
  returnedOrders,
  returnedOrdersDetails,
  supportRequests,
  trendingReports,
  viewDeposit, outlets,

}

List<GoRoute> adminRoutes = [
  GoRoute(
    path: '/${AppRouteAdmin.homepage.name}',
    name: AppRouteAdmin.homepage.name,
    builder: (context, state) => const Homepage(),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.tAndC.name}',
    name: AppRouteAdmin.tAndC.name,
    builder: (context, state) => ActivityTAndC(),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.shipping.name}',
    name: AppRouteAdmin.shipping.name,
    builder: (context, state) => const ActivityShipping(),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.privacyPolicy.name}',
    name: AppRouteAdmin.privacyPolicy.name,
    builder: (context, state) => const ActivityPrivacyPolicy(),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.paymentPolicy.name}',
    name: AppRouteAdmin.paymentPolicy.name,
    builder: (context, state) => const ActivityPaymentPolicy(),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.refund.name}',
    name: AppRouteAdmin.refund.name,
    builder: (context, state) => const ActivityRefund(),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.paintingDetails.name}',
    name: AppRouteAdmin.paintingDetails.name,
    builder: (context, state) => PaintingDetails(paintingId:state.extra as String),
  ),
  GoRoute(
      path: '/${AppRouteAdmin.PaintingByCategory.name}',
      name: AppRouteAdmin.PaintingByCategory.name,
      builder: (context, state) {
        if(state.extra==null){
          return PaintingByCategory();
        }
        else {
          try{
            final category = state.extra as CategoryModel;
            return PaintingByCategory(category:category);
          }catch(e){
            context.goNamed(AppRouteAdmin.homepage.name);
            return Homepage();
          }
        }
      }),
  GoRoute(
      path: '/${AppRouteAdmin.productByLocation.name}',
      name: AppRouteAdmin.productByLocation.name,
      builder: (context, state) {
        print(state.extra);
        if(state.extra==null){
          context.goNamed(AppRouteAdmin.homepage.name);

          return PaintingByCategory();
        }
        else {
          try{
            final location = state.extra as LocationModel;
            return PaintingByCategory(location:location);
          }
          catch(e){
            context.goNamed(AppRouteAdmin.homepage.name);
            return Homepage();
          }
        }
      }),
  GoRoute(
    path: '/${AppRouteAdmin.splash.name}',
    name: AppRouteAdmin.splash.name,
    builder: (context, state) => const SplashScreen(),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.choose.name}',
    name: AppRouteAdmin.choose.name,
    builder: (context, state) => const ActivityChooseType(),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.adminLogin.name}',
    name: AppRouteAdmin.adminLogin.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminLogin(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.adminOtp.name}',
    name: AppRouteAdmin.adminOtp.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminOtp(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.adminDashboard.name}',
    name: AppRouteAdmin.adminDashboard.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminDashboard(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.adminLocation.name}',
    name: AppRouteAdmin.adminLocation.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminLocation(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.adminCategory.name}',
    name: AppRouteAdmin.adminCategory.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: const ActivityAdminCategory(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.addLocation.name}',
    name: AppRouteAdmin.addLocation.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAddLocation(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.adminOwner.name}',
    name: AppRouteAdmin.adminOwner.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminOwnerList(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.adminCustomer.name}',
    name: AppRouteAdmin.adminCustomer.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminCustomerList(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.adminDelivery.name}',
    name: AppRouteAdmin.adminDelivery.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child:  ActivityAdminDeliveryBoyList(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.adminFeedbacks.name}',
    name: AppRouteAdmin.adminFeedbacks.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminFeedbackList(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.addProducts.name}',
    name: AppRouteAdmin.addProducts.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: const ActivityAdminAddProduct(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.productList.name}',
    name: AppRouteAdmin.productList.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminProductList(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.productDetails.name}',
    name: AppRouteAdmin.productDetails.name,
    builder: (context, state) {
      try {
        return ActivityAdminProductDetails(
          product: state.extra as ProductsModel,
        );
      }
      catch(e){
        context.goNamed(AppRouteAdmin.productList.name);
        return ActivityAdminProductList();
      }
    },
  ),
  GoRoute(
    path: '/${AppRouteAdmin.franchiseProfileDetails.name}',
    name: AppRouteAdmin.franchiseProfileDetails.name,
    builder: (context, state) {
      final franchise = state.extra as FranchiseModel?;
      return ActivityFranchiseDetails(franchise: franchise!);
    },
  ),
  GoRoute(
      path: '/${AppRouteAdmin.updateProducts.name}',
      name: AppRouteAdmin.updateProducts.name,
      builder: (context, state) {
        try {
          final product = state.extra as ProductsModel;
          return ActivityUpdateProducts(
            product: product,
          );
        }
        catch(e){
          context.goNamed(AppRouteAdmin.productList.name);
          return ActivityAdminProductList();
        }

      }),
  GoRoute(
    path: '/${AppRouteAdmin.subscriptionList.name}',
    name: AppRouteAdmin.subscriptionList.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminSubscriptionList(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.subscribedUsers.name}',
    name: AppRouteAdmin.subscribedUsers.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminSubscribedUsers(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.allOrders.name}',
    name: AppRouteAdmin.allOrders.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminAllOrders(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.newArrivals.name}',
    name: AppRouteAdmin.newArrivals.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityNewArrival(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.ordersDetails.name}',
    name: AppRouteAdmin.ordersDetails.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminOrdersDetails(orders: state.extra as OrdersModel,),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.returnedOrders.name}',
    name: AppRouteAdmin.returnedOrders.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminReturnedOrders(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.returnedOrdersDetails.name}',
    name: AppRouteAdmin.returnedOrdersDetails.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminReturnedOrdersDetails(orders: state.extra as OrdersModel,),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.supportRequests.name}',
    name: AppRouteAdmin.supportRequests.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminSupportRequestList(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.trendingReports.name}',
    name: AppRouteAdmin.trendingReports.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminTrendingReports(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.AboutUs.name}',
    name: AppRouteAdmin.AboutUs.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: AboutUsPage(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteAdmin.viewDeposit.name}',
    name: AppRouteAdmin.viewDeposit.name,
    builder: (context, state) {
      try {
        return ActivityAdminViewDeposit(
          userId: state.extra as String,
        );
      }
      catch(e){
        context.goNamed(AppRouteAdmin.subscribedUsers.name);
        return ActivityAdminSubscribedUsers();
      }
    },
    // pageBuilder: (context, state) => customTransitionPage(
    //   context: context,
    //   state: state,
    //   child: ActivityAdminViewDeposit(userId:state.extra as String),
    ),
];
