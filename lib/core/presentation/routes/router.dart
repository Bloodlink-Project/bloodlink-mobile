import 'package:go_router/go_router.dart';

import '../../../features/auth/presentation/presentation.dart';
import 'app_routes.dart';

final router = GoRouter(
  routes: <RouteBase>[
    //
    GoRoute(
      path: Routes.splashScreen,
      builder: (context, state) => const SplashScreen(),
    ),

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
  ],
);
