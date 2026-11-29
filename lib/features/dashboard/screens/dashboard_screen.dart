import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../nutrition/widgets/macro_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final weekDays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('FlexTrack'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Header
            Text(
              'Welcome back!',
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Your Weekly Overview',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Weekly Calendar Workout Tracker
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.surfaceLight),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Weekly Workout Streak',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          '🔥 4 Days',
                          style: TextStyle(
                            color: AppTheme.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(7, (index) {
                      // Dummy completed days: Mon, Tue, Thu, Sat
                      final isCompleted = [0, 1, 3, 5].contains(index);
                      final isToday = index == (now.weekday - 1);

                      return Column(
                        children: [
                          Text(
                            weekDays[index],
                            style: TextStyle(
                              color: isToday
                                  ? AppTheme.primary
                                  : AppTheme.textSecondary,
                              fontWeight: isToday
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isCompleted
                                  ? AppTheme.primary
                                  : (isToday
                                      ? AppTheme.surfaceLight
                                      : Colors.transparent),
                              border: Border.all(
                                color: isCompleted
                                    ? AppTheme.primary
                                    : (isToday
                                        ? AppTheme.primary
                                        : AppTheme.surfaceLight),
                                width: 1.5,
                              ),
                            ),
                            child: Icon(
                              isCompleted
                                  ? Icons.check_rounded
                                  : (isToday
                                      ? Icons.fitness_center_rounded
                                      : Icons.circle),
                              size: isCompleted ? 20 : 14,
                              color: isCompleted
                                  ? Colors.black
                                  : AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Today's Fuel (Nutrition Quick View)
            const Text(
              "Today's Nutrition",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.surfaceLight),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        '1,850 / 2,400 kcal',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '550 kcal left',
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: 1850 / 2400,
                      backgroundColor: AppTheme.surfaceLight,
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(AppTheme.primary),
                      minHeight: 8,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: const [
                      MacroCard(
                        label: 'Protein',
                        value: '145g',
                        color: AppTheme.accentBlue,
                      ),
                      SizedBox(width: 8),
                      MacroCard(
                        label: 'Carbs',
                        value: '210g',
                        color: AppTheme.accentOrange,
                      ),
                      SizedBox(width: 8),
                      MacroCard(
                        label: 'Fats',
                        value: '52g',
                        color: AppTheme.accentRed,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
