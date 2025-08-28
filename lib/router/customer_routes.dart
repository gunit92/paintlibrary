import 'package:go_router/go_router.dart';
import 'package:paint_lib/modules/admin/activity_admin_category.dart';
import 'package:paint_lib/modules/auth/customer/activity_customer_login.dart';
import 'package:paint_lib/modules/auth/customer/activity_customer_otp.dart';
import 'package:paint_lib/modules/auth/customer/activity_customer_signup.dart';
import 'package:paint_lib/modules/customer/activity_cart_list.dart';
import 'package:paint_lib/modules/customer/activity_customer_subscription_history.dart';
import 'package:paint_lib/modules/customer/activity_customer_subscription_plans.dart';
import 'package:paint_lib/modules/customer/activity_customer_transaction_history.dart';
import 'package:paint_lib/modules/customer/activity_my_order.dart';
import 'package:paint_lib/modules/customer/activity_wishing_list.dart';
import 'package:paint_lib/modules/dashboard/customer/activity_customer_dashboard.dart';
import 'package:paint_lib/modules/location/admin/activity_admin_location.dart';
import 'package:paint_lib/modules/order/order_details.dart';
import '../modules/onboarding/onboarding_screen.dart';
import 'custom_transition.dart';

enum AppRouteCustomer {
  customerLogin,
  customerSignup,
  customerOtp,
  customerDashboard,
  customerLocation,
  customerCategory,
  cart,
  wishlist,
  myOrder,
  orderDetails,
  customerSubscriptionPlans,
  customerSubscriptionHistory,
  transactionHistory, customerNavdrawer, customer, homepage, newArrivals,
  onboarding
}

List<GoRoute> customerRoutes = [
  GoRoute(
    path: '/${AppRouteCustomer.customerLogin.name}',
    name: AppRouteCustomer.customerLogin.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityCustomerLogin(),
    ),
  ),

  GoRoute(
    path: '/${AppRouteCustomer.customerSignup.name}',
    name: AppRouteCustomer.customerSignup.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityCustomerSignup(),
    ),
  ),

  GoRoute(
    path: '/${AppRouteCustomer.customerOtp.name}',
    name: AppRouteCustomer.customerOtp.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child:  ActivityCustomerOtp(),
    ),
  ),

  GoRoute(
    path: '/${AppRouteCustomer.customerDashboard.name}',
    name: AppRouteCustomer.customerDashboard.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: const ActivityCustomerDashboard(),
    ),
  ),

  GoRoute(
    path: '/${AppRouteCustomer.customerLocation.name}',
    name: AppRouteCustomer.customerLocation.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminLocation(),
    ),
  ),

  GoRoute(
    path: '/${AppRouteCustomer.customerCategory.name}',
    name: AppRouteCustomer.customerCategory.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityAdminCategory(),
    ),
  ),

  GoRoute(
    path: '/${AppRouteCustomer.cart.name}',
    name: AppRouteCustomer.cart.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityCartList(),
    ),
  ),

  GoRoute(
    path: '/${AppRouteCustomer.wishlist.name}',
    name: AppRouteCustomer.wishlist.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityWishingList(),
    ),
  ),

  GoRoute(
    path: '/${AppRouteCustomer.myOrder.name}',
    name: AppRouteCustomer.myOrder.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityMyOrder(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteCustomer.customerSubscriptionPlans.name}',
    name: AppRouteCustomer.customerSubscriptionPlans.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityCustomerSubscriptionPlans(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteCustomer.customerSubscriptionHistory.name}',
    name: AppRouteCustomer.customerSubscriptionHistory.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityCustomerSubscriptionHistory(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteCustomer.orderDetails.name}',
    name: AppRouteCustomer.orderDetails.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: OrderDetails(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteCustomer.transactionHistory.name}',
    name: AppRouteCustomer.transactionHistory.name,
    builder: (context, state) {
      try {
        return ActivityCustomerTransactionHistory();
      }
      catch(e){
        context.goNamed(AppRouteCustomer.customerSubscriptionHistory.name);
        return ActivityCustomerSubscriptionHistory();
      }
    },
  ),
  GoRoute(
    path: '/${AppRouteCustomer.onboarding.name}',
    name: AppRouteCustomer.onboarding.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: OnboardingScreen(),
    ),
  ),

];