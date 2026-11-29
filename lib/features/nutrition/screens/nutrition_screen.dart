import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_theme.dart';
import '../bloc/nutrition_bloc.dart';
import '../models/nutrition_entry.dart';
import '../widgets/macro_card.dart';

class NutritionScreen extends StatefulWidget {
  const NutritionScreen({super.key});

  @override
  State<NutritionScreen> createState() => _NutritionScreenState();
}

class _NutritionScreenState extends State<NutritionScreen> {
  final _mealNameController = TextEditingController();
  final _caloriesController = TextEditingController();
  final _proteinController = TextEditingController();
  final _carbsController = TextEditingController();
  final _fatsController = TextEditingController();

  void _showAddMealDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Log Meal',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _mealNameController,
                decoration: const InputDecoration(labelText: 'Meal Name (e.g. Chicken & Rice)'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _caloriesController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Calories (kcal)'),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _proteinController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Protein (g)'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _carbsController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Carbs (g)'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _fatsController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Fats (g)'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  final meal = _mealNameController.text.trim();
                  final calories = int.tryParse(_caloriesController.text) ?? 0;
                  final protein = double.tryParse(_proteinController.text) ?? 0;
                  final carbs = double.tryParse(_carbsController.text) ?? 0;
                  final fats = double.tryParse(_fatsController.text) ?? 0;

                  if (meal.isNotEmpty) {
                    context.read<NutritionBloc>().add(
                          AddNutritionEntry(
                            NutritionEntry(
                              id: DateTime.now().millisecondsSinceEpoch.toString(),
                              mealName: meal,
                              calories: calories,
                              proteinG: protein,
                              carbsG: carbs,
                              fatsG: fats,
                              loggedAt: DateTime.now(),
                            ),
                          ),
                        );
                    _mealNameController.clear();
                    _caloriesController.clear();
                    _proteinController.clear();
                    _carbsController.clear();
                    _fatsController.clear();
                    Navigator.pop(ctx);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Add Meal', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nutrition Log'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle, color: AppTheme.primary, size: 28),
            onPressed: _showAddMealDialog,
          ),
        ],
      ),
      body: BlocBuilder<NutritionBloc, NutritionState>(
        builder: (context, state) {
          final entries = state is NutritionLoaded ? state.entries : <NutritionEntry>[];
          final totalCalories = state is NutritionLoaded ? state.totalCalories : 0;
          final totalProtein = state is NutritionLoaded ? state.totalProtein : 0.0;
          final totalCarbs = state is NutritionLoaded ? state.totalCarbs : 0.0;
          final totalFats = state is NutritionLoaded ? state.totalFats : 0.0;

          return Column(
            children: [
              // Summary Totals
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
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
                        children: [
                          const Text('Total Calories Today',
                              style: TextStyle(fontWeight: FontWeight.w600)),
                          Text(
                            '$totalCalories kcal',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          MacroCard(
                            label: 'Protein',
                            value: '${totalProtein.toStringAsFixed(0)}g',
                            color: AppTheme.accentBlue,
                          ),
                          const SizedBox(width: 8),
                          MacroCard(
                            label: 'Carbs',
                            value: '${totalCarbs.toStringAsFixed(0)}g',
                            color: AppTheme.accentOrange,
                          ),
                          const SizedBox(width: 8),
                          MacroCard(
                            label: 'Fats',
                            value: '${totalFats.toStringAsFixed(0)}g',
                            color: AppTheme.accentRed,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Meal History
              Expanded(
                child: entries.isEmpty
                    ? Center(
                        child: Text(
                          'No meals logged yet today.\nTap + to add your first meal!',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppTheme.textSecondary),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: entries.length,
                        separatorBuilder: (_, index) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final item = entries[index];
                          return Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppTheme.surface,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.mealName,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'P: ${item.proteinG.toStringAsFixed(0)}g  C: ${item.carbsG.toStringAsFixed(0)}g  F: ${item.fatsG.toStringAsFixed(0)}g',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppTheme.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  '${item.calories} kcal',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: AppTheme.primary,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
