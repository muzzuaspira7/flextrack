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
}

class PlannedExercise {
  final Exercise exercise;
  final List<WorkoutSet> sets;

  const PlannedExercise({
    required this.exercise,
    required this.sets,
  });
}

class WorkoutPlan {
  final String id;
  final String name; // e.g. "Chest & Triceps Day", "Push Day"
  final String description;
  final List<PlannedExercise> exercises;

  const WorkoutPlan({
    required this.id,
    required this.name,
    this.description = '',
    required this.exercises,
  });
}
