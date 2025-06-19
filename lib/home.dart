import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'core/presentation/routes/app_routes.dart';
import 'features/auth/domain/domain.dart';

import 'features/transfusions/domain/domain.dart';
import 'features/transfusions/presentation/bloc/transfusion_bloc.dart';

import 'features/transfusions/presentation/widgets/transfusions_list.dart';
import 'injection_container.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _BottomNavBar(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        shape: const CircleBorder(),
        onPressed: () {
          context.push(Routes.appointments);
        },
        child: const Icon(Icons.bloodtype, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Header(),
                SizedBox(height: 20.h),
                _SearchBar(),
                SizedBox(height: 24.h),
                _DonateBanner(),
                SizedBox(height: 20.h),
                Text("Live's You've Touched",
                    style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface)),
                SizedBox(height: 20.h),
                BlocProvider(
                  create: (context) => TransfusionBloc(
                    getTransfusion: serviceLocator<GetTransfusionById>(),
                    getAllTransfusions: serviceLocator<GetTransfusions>(),
                    getCurrentUser: serviceLocator<GetCurrentUser>(),
                  )..add(LoadAllTransfusionsEvent()),
                  child: TransfusionListView(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //  add a female or male profile icon based on gender
        CircleAvatar(
          radius: 24,
          backgroundColor: Colors.grey[200],
          child: Icon(
            Icons.person,
            size: 32,
            color: const Color(0xFFDD2804),
          ),
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hello 👋',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text('How are today?', style: TextStyle(color: Colors.grey)),
          ],
        ),
        const Spacer(),
        const Icon(Icons.notifications_none),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Find nearby centers',
              prefixIcon: Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () {
            context.push(Routes.collectionCenters);
          },
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Icon(Icons.location_on, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

class _DonateBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.black, borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Donate Blood, Save Lives',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('20 minutes is all that\'s needed to save someone\'s life',
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              'https://img.freepik.com/free-photo/portrait-doctor-holding-blood-sample-donation-campaign_23-2148721225.jpg',
              width: 60,
              height: 80,
              fit: BoxFit.cover,
            ),
          )
        ],
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Icon(Icons.water_drop, color: Colors.red), // Home
          GestureDetector(
            child: Icon(Icons.calendar_today), // Appointments
            onTap: () => {
              context.push(Routes.appointments),
            },
          ),
          SizedBox(width: 40), // Space for FAB
          GestureDetector(
            child: Icon(Icons.campaign), // Appointments
            onTap: () => {
              context.push(Routes.campaigns),
            },
          ),
          GestureDetector(
            child: Icon(Icons.person_outline),
            onTap: () => {
              context.push(Routes.profile),
            },
          ),
        ],
      ),
    );
  }
}
