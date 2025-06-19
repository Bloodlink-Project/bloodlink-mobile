import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'bloc_observer.dart';
import 'core/presentation/routes/router.dart';
import 'features/appointment/presentation/bloc/appointment_bloc.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/campaign/presentation/bloc/campaign_bloc.dart';
import 'features/collection_center/presentation/bloc/collection_center_bloc.dart';
import 'features/transfusions/presentation/bloc/transfusion_bloc.dart';
import 'injection_container.dart' as di;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Bloc.observer = SimpleBlocObserver();

  await di.init();

  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // AuthBloc
        BlocProvider(
          create: (context) =>
              di.serviceLocator<AuthBloc>()..add(const AuthLoadRequested()),
        ),

        // CampaignBloc
        BlocProvider(
          create: (context) => di.serviceLocator<CampaignBloc>(),
        ),

        // AppointmentBloc
        BlocProvider(
          create: (context) => di.serviceLocator<AppointmentBloc>(),
        ),

        // TransfusionBloc
        BlocProvider(
          create: (context) => di.serviceLocator<TransfusionBloc>(),
        ),

        // CollectionCenterBloc
        BlocProvider(
          create: (context) => di.serviceLocator<CollectionCenterBloc>(),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        child: MaterialApp.router(
          title: 'Bloodlink',
          theme: ThemeData(
            colorScheme: const ColorScheme(
              brightness: Brightness.light,
              primary: Color(0xFF0C8CE9),
              // secondary: Color(0xFF3E50F3),
              secondary: Color(0xFF151D48),
              surface: Color(0xFFFFFFFF),
              error: Color(0xFFB00020),
              onPrimary: Color(0xFFFFFFFF),
              onSecondary: Color(0xFFFFFFFF),
              onSurface: Color(0xFF151D48),
              onError: Color(0xFFFFFFFF),
            ),

            //
            //! Font
            fontFamily: 'Poppins',
            textTheme: const TextTheme(
              titleSmall: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              titleMedium: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              titleLarge: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
              bodySmall: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              bodyMedium: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
              bodyLarge: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
              headlineLarge: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF151D48),
              ),
            ),
          ),

          //
          debugShowCheckedModeBanner: false,

          routerConfig: router,
        ),
      ),
    );
  }
}
