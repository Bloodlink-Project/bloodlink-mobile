import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../features/auth/presentation/presentation.dart';
import '../widgets/button.dart';
import 'app_routes.dart';

final router = GoRouter(
  routes: <RouteBase>[
    //
    GoRoute(
      path: Routes.splashScreen,
      builder: (context, state) => const SplashScreen(),
    ),

    // Authentication Routes
    //
    GoRoute(
      path: Routes.login,
      builder: (context, state) => const LoginPage(),
    ),

    //
    GoRoute(
      path: Routes.register,
      builder: (context, state) => const RegisterPage(),
    ),

    // Home Route
    //
    GoRoute(path: Routes.home, builder: (context, state) => const SplashScreen()
        // builder: (context, state) => Scaffold(
        //   body: Flex(direction: Axis.vertical, children: [
        //     Expanded(
        //       child: Row(children: [
        //         Text('Home'),
        //         Button(
        //           text: 'Login',
        //           onPressed: () => context.push(Routes.login),
        //         ),
        //         Button(
        //           text: 'Register',
        //           onPressed: () => context.push(Routes.register),
        //         ),
        //       ]),
        //     ),
        //     Expanded(
        //       child: Center(
        //         child: Text('Bottom Navigation Bar'),
        //       ),
        //     ),
        //   ]),
        // ),
        ),
  ],
);
