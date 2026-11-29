class Exercise {
  final String id;
  final String name;
  final String targetMuscle; // e.g. 'Chest', 'Back', 'Legs', 'Shoulders', 'Arms', 'Core'
  final String equipment;
  final String instructions;

  const Exercise({
    required this.id,
    required this.name,
    required this.targetMuscle,
    required this.equipment,
    this.instructions = '',
  });

  // Built-in starter exercises for offline & instant response
  static const List<Exercise> defaultExercises = [
    // Chest
    Exercise(
      id: 'bench_press',
      name: 'Barbell Bench Press',
      targetMuscle: 'Chest',
      equipment: 'Barbell',
      instructions: 'Lie on bench, grip bar slightly wider than shoulder-width, lower to chest and press up.',
    ),
    Exercise(
      id: 'incline_dumbbell_press',
      name: 'Incline Dumbbell Press',
      targetMuscle: 'Chest',
      equipment: 'Dumbbells',
      instructions: 'Set bench to 30-45 degrees, press dumbbells up over upper chest.',
    ),
    Exercise(
      id: 'cable_crossover',
      name: 'Cable Flyes / Crossover',
      targetMuscle: 'Chest',
      equipment: 'Cable',
      instructions: 'Bring cables together in front of chest in a hugging motion.',
    ),
    Exercise(
      id: 'push_ups',
      name: 'Push-Ups',
      targetMuscle: 'Chest',
      equipment: 'Bodyweight',
      instructions: 'Keep body in straight plank, lower chest to floor and push back up.',
    ),

    // Back
    Exercise(
      id: 'deadlift',
      name: 'Conventional Deadlift',
      targetMuscle: 'Back',
      equipment: 'Barbell',
      instructions: 'Hinge at hips, keep spine neutral, lift bar keeping it close to shins.',
    ),
    Exercise(
      id: 'lat_pulldown',
      name: 'Lat Pulldown',
      targetMuscle: 'Back',
      equipment: 'Cable',
      instructions: 'Pull bar down towards upper chest while engaging lats.',
    ),
    Exercise(
      id: 'bent_over_row',
      name: 'Barbell Row',
      targetMuscle: 'Back',
      equipment: 'Barbell',
      instructions: 'Hinge forward at 45 degrees, pull bar to lower ribcage.',
    ),

    // Legs
    Exercise(
      id: 'barbell_squat',
      name: 'Barbell Back Squat',
      targetMuscle: 'Legs',
      equipment: 'Barbell',
      instructions: 'Squat down until thighs are parallel to ground, drive through midfoot.',
    ),
    Exercise(
      id: 'romanian_deadlift',
      name: 'Romanian Deadlift (RDL)',
      targetMuscle: 'Legs',
      equipment: 'Barbell',
      instructions: 'Push hips back with slight knee bend to stretch hamstrings, then lock out.',
    ),
    Exercise(
      id: 'leg_press',
      name: 'Leg Press',
      targetMuscle: 'Legs',
      equipment: 'Machine',
      instructions: 'Lower sled until knees reach 90 degrees, press upward without locking knees.',
    ),

    // Shoulders
    Exercise(
      id: 'overhead_press',
      name: 'Overhead Barbell Press',
      targetMuscle: 'Shoulders',
      equipment: 'Barbell',
      instructions: 'Press bar overhead directly over midfoot to full lockout.',
    ),
    Exercise(
      id: 'lateral_raise',
      name: 'Dumbbell Lateral Raise',
      targetMuscle: 'Shoulders',
      equipment: 'Dumbbells',
      instructions: 'Raise dumbbells outward to shoulder level with slight elbow bend.',
    ),

    // Arms
    Exercise(
      id: 'bicep_curl',
      name: 'Barbell Bicep Curl',
      targetMuscle: 'Arms',
      equipment: 'Barbell',
      instructions: 'Curl bar up keeping elbows stationary at your sides.',
    ),
    Exercise(
      id: 'tricep_pushdown',
      name: 'Cable Tricep Pushdown',
      targetMuscle: 'Arms',
      equipment: 'Cable',
      instructions: 'Extend arms down focusing on tricep contraction.',
    ),
  ];
}
