import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import 'create_plan_screen.dart';

class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key});

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  String _selectedCategory = 'Full Body';
  final List<String> _categories = [
    'Full Body',
    'Chest',
    'Abs',
    'Legs',
    'Glutes',
    'Arms',
    'Yoga',
  ];

  final List<Map<String, dynamic>> _workoutPrograms = [
    {
      'title': 'Legs Program',
      'subtitle': 'Engage your core with this quick intense session',
      'duration': '15 min',
      'reps': '4 reps',
      'category': 'Legs',
      'color': const Color(0xFF2A201C),
    },
    {
      'title': 'Chest & Triceps Blast',
      'subtitle': 'Bench press, incline dumbbells, and cable flyes',
      'duration': '30 min',
      'reps': '5 sets',
      'category': 'Chest',
      'color': const Color(0xFF1E2420),
    },
    {
      'title': 'Core Crusher',
      'subtitle': 'Dynamic routines for a toned midsection',
      'duration': '25 min',
      'reps': '2 reps',
      'category': 'Abs',
      'color': const Color(0xFF1E222A),
    },
    {
      'title': 'Shoulder Shaper',
      'subtitle': 'Exercises focusing on shoulder definition and press',
      'duration': '18 min',
      'reps': '5 reps',
      'category': 'Arms',
      'color': const Color(0xFF271F2A),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedCategory == 'Full Body'
        ? _workoutPrograms
        : _workoutPrograms
            .where((w) => w['category'] == _selectedCategory)
            .toList();

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Bar: ← Workouts + Add button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.arrow_back_rounded, color: Colors.white, size: 24),
                      SizedBox(width: 14),
                      Text(
                        'Workouts',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_rounded, color: AppTheme.primary, size: 28),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CreatePlanScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Exact Pill Search Bar from screenshot
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceMuted,
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: AppTheme.surfaceBorder, width: 1.2),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.search_rounded, color: AppTheme.textSecondary, size: 20),
                    SizedBox(width: 12),
                    Text(
                      'Search Workouts',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Category Chips matching screenshot (Full Body = solid white pill)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: _categories.map((cat) {
                  final isSelected = _selectedCategory == cat;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedCategory = cat),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.white : AppTheme.surface,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: isSelected ? Colors.white : AppTheme.surfaceBorder,
                          ),
                        ),
                        child: Text(
                          cat,
                          style: TextStyle(
                            color: isSelected ? Colors.black : AppTheme.textSecondary,
                            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 16),

            // Workout Cards List
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.only(left: 20, right: 20, bottom: 100),
                itemCount: filtered.length,
                separatorBuilder: (_, index) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final prog = filtered[index];
                  return Container(
                    height: 180,
                    decoration: BoxDecoration(
                      color: prog['color'] as Color,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppTheme.surfaceBorder),
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://images.unsplash.com/photo-1517838277536-f5f99be501cd?w=600&auto=format&fit=crop&q=80',
                        ),
                        fit: BoxFit.cover,
                        opacity: 0.28,
                      ),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Pills Row: Duration & Reps
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.6),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.timer_outlined, color: Colors.white, size: 13),
                                  const SizedBox(width: 4),
                                  Text(
                                    prog['duration'],
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.6),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.refresh_rounded, color: Colors.white, size: 13),
                                  const SizedBox(width: 4),
                                  Text(
                                    prog['reps'],
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        // Title & Subtitle
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              prog['title'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.4,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              prog['subtitle'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppTheme.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
