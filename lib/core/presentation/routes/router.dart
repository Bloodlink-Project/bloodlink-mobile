import 'package:go_router/go_router.dart';

import '../../../features/appointment/presentation/pages/appointment_detail.dart';
import '../../../features/appointment/presentation/pages/appointment_form.dart';
import '../../../features/appointment/presentation/pages/appointment_list.dart';
import '../../../features/auth/presentation/pages/profile.dart';
import '../../../features/auth/presentation/presentation.dart';
import '../../../features/campaign/presentation/pages/campaign_screen.dart';
import '../../../features/collection_center/domain/entities/collection_center.dart';
import '../../../features/collection_center/presentation/pages/collection_centers_page.dart';
import '../../../home.dart';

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
    GoRoute(
      path: Routes.home,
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
      //         Button(
      //           text: 'Appointment',
      //           onPressed: () => context.push(Routes.appointments),
      //         )
      //       ]),
      //     ),
      //     Expanded(
      //       child: Center(
      //         child: Text('Bottom Navigation Bar'),
      //       ),
      //     ),
      //   ]),
      // ),

      // builder: (context, state) => const UserProfile(),
      builder: (context, state) => const HomeScreen(),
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

    // Campaign Routes
    GoRoute(
      path: Routes.campaigns,
      builder: (context, state) => const CampaignScreen(),
    ),

    // Appointment Routes
    GoRoute(
      path: Routes.appointments,
      builder: (context, state) => const AppointmentScreen(),
    ),

    GoRoute(
      path: Routes.appointmentCreate,
      builder: (context, state) {
        final center = state.extra as CollectionCenter;
        return AppointmentFormScreen(center: center);
      },
    ),

    GoRoute(
      path: Routes.appointmentDetails,
      builder: (context, state) {
        final id = state.extra ?? state.pathParameters['id'];
        return AppointmentDetailScreen(id: id?.toString() ?? '');
      },
    ),

    // Profile Route
    GoRoute(
      path: Routes.profile,
      builder: (context, state) => const ProfilePage(),
    ),

    // Collection Center Route
    GoRoute(
      path: Routes.collectionCenters,
      builder: (context, state) => const CollectionCentersPage(),
    ),
  ],
);
