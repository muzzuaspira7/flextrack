import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../dashboard/screens/dashboard_screen.dart';
import '../nutrition/screens/nutrition_screen.dart';
import '../workout/screens/workout_screen.dart';
import '../progress_photos/screens/progress_photos_screen.dart';
import '../profile/screens/profile_screen.dart';
import 'widgets/floating_bottom_bar.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    DashboardScreen(),
    NutritionScreen(),
    WorkoutScreen(),
    ProgressPhotosScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Stack(
        children: [
          IndexedStack(
            index: _currentIndex,
            children: _screens,
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: FloatingBottomBar(
              currentIndex: _currentIndex,
              onTap: (index) => setState(() => _currentIndex = index),
            ),
          ),
        ],
      ),
    );
  }
}
