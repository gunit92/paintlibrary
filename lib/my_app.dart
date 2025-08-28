import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/utils/navigation_service.dart';
import 'package:responsive_framework/responsive_framework.dart';

import 'router/app_router.dart';
import 'utils/constants/theme.dart';

class MyApp extends ConsumerWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // NavigationService.setContext(context); // Store context globally
    });

    return MaterialApp.router(
      routerConfig: router,  // ✅ Uses global GoRouter
      title: 'PaintLib',
      theme: KLightStyle.themeData(2, context),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      builder: (context, child) => ResponsiveBreakpoints.builder(
        breakpoints: [
          const Breakpoint(start: 0, end: 450, name: MOBILE),
          const Breakpoint(start: 451, end: 1200, name: TABLET),
          const Breakpoint(start: 801, end: double.maxFinite, name: DESKTOP),
          const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
        ],
        child: child!,
      ),
    );
  }
}
