import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../models/exercise.dart';

class CreatePlanScreen extends StatefulWidget {
  const CreatePlanScreen({super.key});

  @override
  State<CreatePlanScreen> createState() => _CreatePlanScreenState();
}

class _CreatePlanScreenState extends State<CreatePlanScreen> {
  final _nameController = TextEditingController();
  final List<Exercise> _selectedExercises = [];

  void _showAddExerciseModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return ListView.builder(
          itemCount: Exercise.defaultExercises.length,
          itemBuilder: (ctx, index) {
            final ex = Exercise.defaultExercises[index];
            final isAdded = _selectedExercises.any((e) => e.id == ex.id);

            return ListTile(
              leading: const Icon(Icons.fitness_center_rounded, color: AppTheme.primary),
              title: Text(ex.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${ex.targetMuscle} • ${ex.equipment}'),
              trailing: Icon(
                isAdded ? Icons.check_circle : Icons.add_circle_outline,
                color: isAdded ? AppTheme.primary : AppTheme.textSecondary,
              ),
              onTap: () {
                setState(() {
                  if (isAdded) {
                    _selectedExercises.removeWhere((e) => e.id == ex.id);
                  } else {
                    _selectedExercises.add(ex);
                  }
                });
                Navigator.pop(ctx);
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Workout Plan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Plan Name (e.g. Chest & Triceps Blast)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Exercises in Plan',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                TextButton.icon(
                  onPressed: _showAddExerciseModal,
                  icon: const Icon(Icons.add, color: AppTheme.primary),
                  label: const Text('Add', style: TextStyle(color: AppTheme.primary)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _selectedExercises.isEmpty
                  ? Center(
                      child: Text(
                        'No exercises added yet.\nTap "Add" to select exercises.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppTheme.textSecondary),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _selectedExercises.length,
                      itemBuilder: (context, index) {
                        final ex = _selectedExercises[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            title: Text(ex.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text('${ex.targetMuscle} • 3 sets'),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline, color: AppTheme.accentRed),
                              onPressed: () {
                                setState(() {
                                  _selectedExercises.removeAt(index);
                                });
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
            ElevatedButton(
              onPressed: () {
                if (_nameController.text.trim().isNotEmpty) {
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Save Workout Plan', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
