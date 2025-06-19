import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../routes/app_routes.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int)? onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80, // Increased height to accommodate elevated button
      child: Stack(
        children: [
          // Background bar
          Positioned.fill(
            child: BottomAppBar(
              shape: const CircularNotchedRectangle(),
              notchMargin: 8.0,
              // transparent background
              color: Colors.transparent,
            ),
          ),

          // Navigation items
          Positioned.fill(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(context, Icons.water_drop, Routes.home, 0),
                _buildNavItem(
                    context, Icons.calendar_today, Routes.appointments, 1),
                // const SizedBox(width: 40), // Space for FAB
                _buildNavItem(context, Icons.campaign, Routes.campaigns, 2),
                _buildNavItem(context, Icons.person_outline, Routes.profile, 3),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
      BuildContext context, IconData icon, String route, int index) {
    final isActive = currentIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (ModalRoute.of(context)?.settings.name != route) {
            context.go(route);
            onTap?.call(index);
          }
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Elevated container for active item
            if (isActive)
              Container(
                margin: const EdgeInsets.only(bottom: 20),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFDD2804),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  // size: 28, // Larger size for active icon
                ),
              )
            else
              Icon(
                icon,
                color: Colors.grey,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
}
