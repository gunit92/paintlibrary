import 'package:go_router/go_router.dart';
import 'package:paint_lib/core/data/models/orders_model.dart';
import 'package:paint_lib/modules/auth/delivery/activity_delivery_login.dart';
import 'package:paint_lib/modules/auth/delivery/activity_delivery_otp.dart';
import 'package:paint_lib/modules/auth/delivery/activity_delivery_signup.dart';
import 'package:paint_lib/modules/dashboard/delivery/activity_delivery_dashboard.dart';
import 'package:paint_lib/modules/deliveryboy/activity_delivery_all_orders.dart';
import 'package:paint_lib/modules/deliveryboy/activity_delivery_delivered_orders.dart';
import 'package:paint_lib/modules/deliveryboy/activity_delivery_delivered_orders_details.dart';
import 'package:paint_lib/modules/deliveryboy/activity_delivery_orders_details.dart';
import 'package:paint_lib/modules/deliveryboy/activity_delivery_returned_orders.dart';
import 'package:paint_lib/modules/deliveryboy/activity_delivery_returned_orders_details.dart';
import 'custom_transition.dart';

enum AppRouteDelivery {
  deliveryLogin,
  deliverySignup,
  deliveryOtp,
  deliveryDashboard,
  notActiveAccount,
  deliveryAllOrders,
  deliveryOrdersDetails,
  deliveryReturnedOrders,
  deliveryReturnedOrdersDetails,
  deliveryDeliveredOrders,
  deliveryDeliveredOrdersDetails,
}

List<GoRoute> deliveryRoutes = [
  GoRoute(
    path: '/${AppRouteDelivery.deliveryLogin.name}',
    name: AppRouteDelivery.deliveryLogin.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityDeliveryLogin(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteDelivery.deliverySignup.name}',
    name: AppRouteDelivery.deliverySignup.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityDeliverySignup(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteDelivery.deliveryOtp.name}',
    name: AppRouteDelivery.deliveryOtp.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child: ActivityDeliveryOtp(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteDelivery.deliveryDashboard.name}',
    name: AppRouteDelivery.deliveryDashboard.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child:  ActivityDeliveryDashboard(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteDelivery.deliveryAllOrders.name}',
    name: AppRouteDelivery.deliveryAllOrders.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child:  ActivityDeliveryAllOrders(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteDelivery.deliveryOrdersDetails.name}',
    name: AppRouteDelivery.deliveryOrdersDetails.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child:  ActivityDeliveryOrdersDetails(orders: state.extra as OrdersModel),
    ),
  ),
  GoRoute(
    path: '/${AppRouteDelivery.deliveryReturnedOrders.name}',
    name: AppRouteDelivery.deliveryReturnedOrders.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child:  ActivityDeliveryReturnedOrders(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteDelivery.deliveryReturnedOrdersDetails.name}',
    name: AppRouteDelivery.deliveryReturnedOrdersDetails.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child:  ActivityDeliveryReturnedOrdersDetails(orders: state.extra as OrdersModel),
    ),
  ),
  GoRoute(
    path: '/${AppRouteDelivery.deliveryDeliveredOrders.name}',
    name: AppRouteDelivery.deliveryDeliveredOrders.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child:  ActivityDeliveryDeliveredOrders(),
    ),
  ),
  GoRoute(
    path: '/${AppRouteDelivery.deliveryDeliveredOrdersDetails.name}',
    name: AppRouteDelivery.deliveryDeliveredOrdersDetails.name,
    pageBuilder: (context, state) => customTransitionPage(
      context: context,
      state: state,
      child:  ActivityDeliveryDeliveredOrdersDetails(orders: state.extra as OrdersModel),
    ),
  ),
];
