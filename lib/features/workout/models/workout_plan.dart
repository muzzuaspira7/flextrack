import 'exercise.dart';

class WorkoutSet {
  final int setNumber;
  final double weightKg;
  final int reps;
  final bool isCompleted;

  const WorkoutSet({
    required this.setNumber,
    required this.weightKg,
    required this.reps,
    this.isCompleted = false,
  });

  WorkoutSet copyWith({
    int? setNumber,
    double? weightKg,
    int? reps,
    bool? isCompleted,
  }) {
    return WorkoutSet(
      setNumber: setNumber ?? this.setNumber,
      weightKg: weightKg ?? this.weightKg,
      reps: reps ?? this.reps,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toJson() => {
        'setNumber': setNumber,
        'weightKg': weightKg,
        'reps': reps,
        'isCompleted': isCompleted,
      };

  factory WorkoutSet.fromJson(Map<String, dynamic> json) => WorkoutSet(
        setNumber: json['setNumber'] as int? ?? 1,
        weightKg: (json['weightKg'] as num?)?.toDouble() ?? 0.0,
        reps: json['reps'] as int? ?? 10,
        isCompleted: json['isCompleted'] as bool? ?? false,
      );
}

class PlannedExercise {
  final Exercise exercise;
  final List<WorkoutSet> sets;

  const PlannedExercise({
    required this.exercise,
    required this.sets,
  });

  Map<String, dynamic> toJson() => {
        'exercise': {
          'id': exercise.id,
          'name': exercise.name,
          'targetMuscle': exercise.targetMuscle,
          'equipment': exercise.equipment,
          'instructions': exercise.instructions,
        },
        'sets': sets.map((s) => s.toJson()).toList(),
      };

  factory PlannedExercise.fromJson(Map<String, dynamic> json) {
    final exJson = json['exercise'] as Map<String, dynamic>;
    final ex = Exercise(
      id: exJson['id'] as String? ?? 'custom',
      name: exJson['name'] as String? ?? 'Exercise',
      targetMuscle: exJson['targetMuscle'] as String? ?? 'Full Body',
      equipment: exJson['equipment'] as String? ?? 'Bodyweight',
      instructions: exJson['instructions'] as String? ?? '',
    );
    final setsList = (json['sets'] as List<dynamic>?)
            ?.map((s) => WorkoutSet.fromJson(s as Map<String, dynamic>))
            .toList() ??
        [];
    return PlannedExercise(exercise: ex, sets: setsList);
  }
}

class WorkoutPlan {
  final String id;
  final String name; // e.g. "Push Day", "Chest & Triceps"
  final String category; // e.g. "Push", "Chest", "Full Body"
  final String description;
  final List<PlannedExercise> exercises;

  const WorkoutPlan({
    required this.id,
    required this.name,
    this.category = 'Full Body',
    this.description = '',
    required this.exercises,
  });

  int get totalSets =>
      exercises.fold(0, (sum, item) => sum + item.sets.length);

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'description': description,
        'exercises': exercises.map((e) => e.toJson()).toList(),
      };

  factory WorkoutPlan.fromJson(Map<String, dynamic> json) {
    final exList = (json['exercises'] as List<dynamic>?)
            ?.map((e) => PlannedExercise.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];
    return WorkoutPlan(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? 'Custom Routine',
      category: json['category'] as String? ?? 'Full Body',
      description: json['description'] as String? ?? '',
      exercises: exList,
    );
  }
}
