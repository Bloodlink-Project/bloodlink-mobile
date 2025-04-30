import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/routes/routes.dart';
import '../bloc/auth_bloc.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthLoadSuccess) {
                context.push(Routes.home);
              } else if (state is AuthLoadFailure) {
                context.push(Routes.login);
              }
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  width: 60.w,
                  height: 60.h,
                ),
                SizedBox(height: 20.h),

                //
                const Text(
                  'Welcome to Bloodlink',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 20.h),

                //
                Image.asset(
                  'assets/images/splash/doctor.png',
                  width: 300.w,
                  height: 300.h,
                ),
                SizedBox(height: 20.h),

                //
                const Text(
                  'Join Bloodlink, Save lives!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 20.h),

                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Track your donation history, get notified when your blood type is needed, and find the nearest donation site—all from your phone.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                  ),
                ),

                //
                ElevatedButton(
                  onPressed: () {
                    context.push(Routes.login);
                  },
                  child: const Text('Login'),
                ),
                ElevatedButton(
                  onPressed: () {
                    context.push(Routes.register);
                  },
                  child: const Text('Register'),
                ),
              ],
            )),
      ),
    );
  }
}
