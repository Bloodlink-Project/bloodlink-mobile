import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/presentation/routes/app_routes.dart';
import '../../../../core/presentation/widgets/snackbar.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/registration_form.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthRegisterSuccess) {
          context.go(Routes.login);
          showInfo(context, 'Registered successfully');
        } else if (state is AuthRegisterFailure) {
          showError(context, state.message);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('New Donor Registration'),
          actions: [
            IconButton(
              icon: const Icon(Icons.login),
              onPressed: () {
                context.go(Routes.login);
              },
            ),
          ],
        ),
        body: Container(
          height: 690.h,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFBBCAFF), Color(0xFFFFFFFF), Color(0xFFFFDAEF)],
              stops: [0.0, 0.6, 1],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Center(
                  child: Container(
                    padding: EdgeInsets.all(20.w),
                    height: 150.h,
                    clipBehavior: Clip.none,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withValues(alpha: 0.3),
                          blurRadius: 10,
                          spreadRadius: 2,
                        )
                      ],
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // Logo and Slogan
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Logo
                            Image.asset(
                              'assets/images/logo.png',
                              height: 30.h,
                              width: 30.w,
                            ),
                            SizedBox(width: 8.h),
                            Text(
                              'BloodLink',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),

                            // Slogan
                            SizedBox(height: 8.h),
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Join BloodLink, Save lives!',
                                style:
                                    TextStyle(fontSize: 18, color: Colors.grey),
                              ),
                            ),
                            SizedBox(height: 24.h),
                          ],
                        ),
                        SizedBox(height: 8.h),

                        // Balloon image
                        Positioned(
                          top: 0.h,
                          right: -50,
                          child: Image.asset(
                            'assets/images/auth/hotballoon.png',
                            height: 120.h,
                          ),
                        )
                      ],
                    ),
                  ),
                ),

                // Registration form
                SizedBox(height: 30.h),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Get Started!',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      RegisterForm(),
                    ],
                  ),
                ),

                // Link to login page
                SizedBox(height: 8.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account?',
                      textAlign: TextAlign.end,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      width: 8.w,
                    ),
                    GestureDetector(
                      onTap: () => context.push(Routes.login),
                      child: Text(
                        'Login',
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          color: Color(
                            0xFFDD2804,
                          ),
                        ),
                      ),
                    )
                  ],
                ),

                SizedBox(height: 12.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
