import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static void navigateTo(String routeName) {
    print(routeName);
    final context = navigatorKey.currentContext;
    print(context);
    if (context != null && context.mounted) {
      context.goNamed(routeName);
    }
  }
}
