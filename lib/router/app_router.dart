import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/router/customer_routes.dart';
import 'package:paint_lib/router/delivery_routes.dart';
import 'package:paint_lib/router/franchise_routes.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../utils/navigation_service.dart';




final _key = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);


  // Determine the routes based on user type
  final routes = [
    ...adminRoutes,
    ...customerRoutes,
    ...franchiseRoutes,
    ...deliveryRoutes
  ];




  print(routes);
  return GoRouter(
    navigatorKey: NavigationService.navigatorKey,
    debugLogDiagnostics: true,
    /// Initial Routing Location
    initialLocation: '/homepage',
    /// The listeners are typically used to notify clients that the object has been
    /// updated.
    refreshListenable: authState,
    routes: routes,
    redirect: (context, state) {
      print("redirect");
      print(state.path);
       return state.path;

    },
  );
});
