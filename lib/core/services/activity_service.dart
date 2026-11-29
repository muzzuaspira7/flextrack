import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import '../supabase_config.dart';
import '../../features/workout/models/workout_plan.dart';

class ActivityService extends ChangeNotifier {
  static final ActivityService _instance = ActivityService._internal();
  factory ActivityService() => _instance;
  ActivityService._internal();

  String _currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

  int _stepsToday = 0;
  int _activeCaloriesToday = 0;
  double _distanceKmToday = 0.0;
  int _dailyCalorieGoal = 2000;

  // Weekly steps for Monday (1) through Sunday (7)
  final Map<int, int> _weeklySteps = {
    1: 0,
    2: 0,
    3: 0,
    4: 0,
    5: 0,
    6: 0,
    7: 0,
  };

  // Custom Workout Plans created by user
  final List<WorkoutPlan> _customPlans = [];

  // Workouts logged today
  final List<Map<String, dynamic>> _todayWorkouts = [];

  int get stepsToday => _stepsToday;
  int get activeCaloriesToday => _activeCaloriesToday;
  double get distanceKmToday => _distanceKmToday;
  int get dailyCalorieGoal => _dailyCalorieGoal;
  Map<int, int> get weeklySteps => Map.unmodifiable(_weeklySteps);
  List<WorkoutPlan> get customPlans => List.unmodifiable(_customPlans);
  List<Map<String, dynamic>> get todayWorkouts => List.unmodifiable(_todayWorkouts);

  double get goalProgress {
    if (_dailyCalorieGoal <= 0) return 0.0;
    final progress = _activeCaloriesToday / _dailyCalorieGoal;
    return progress.clamp(0.0, 1.0);
  }

  int get goalPercentage => (goalProgress * 100).toInt();

  Future<void> init() async {
    _checkDailyReset();
    await _loadFromSupabase();
  }

  void _checkDailyReset() {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    if (_currentDate != today) {
      // New day: reset today's counters to zero
      _currentDate = today;
      _stepsToday = 0;
      _activeCaloriesToday = 0;
      _distanceKmToday = 0.0;
      _todayWorkouts.clear();
      notifyListeners();
    }
  }

  Future<void> _loadFromSupabase() async {
    try {
      final user = SupabaseConfig.client.auth.currentUser;
      if (user == null) return;

      final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

      // 1. Fetch today's daily activity
      final actResp = await SupabaseConfig.client
          .from('daily_activities')
          .select()
          .eq('user_id', user.id)
          .eq('activity_date', today)
          .maybeSingle();

      if (actResp != null) {
        _stepsToday = actResp['steps'] as int? ?? 0;
        _activeCaloriesToday = actResp['active_calories'] as int? ?? 0;
        _distanceKmToday = ((actResp['distance_km'] as num?)?.toDouble()) ??
            (_stepsToday * 0.00075);
        _weeklySteps[DateTime.now().weekday] = _stepsToday;
      } else {
        // Fresh day/account: keep 0
        _stepsToday = 0;
        _activeCaloriesToday = 0;
        _distanceKmToday = 0.0;
      }

      // 2. Fetch custom workout plans
      final plansResp = await SupabaseConfig.client
          .from('workout_plans')
          .select()
          .eq('user_id', user.id)
          .order('created_at', ascending: false);

      _customPlans.clear();
      for (final row in plansResp) {
        try {
          _customPlans.add(WorkoutPlan.fromJson(row));
        } catch (_) {}
      }

      // 3. Fetch today's workout logs
      final workoutResp = await SupabaseConfig.client
          .from('workout_logs')
          .select()
          .eq('user_id', user.id)
          .gte('logged_at', '${today}T00:00:00')
          .order('logged_at', ascending: false);

      _todayWorkouts.clear();
      for (final row in workoutResp) {
        _todayWorkouts.add(Map<String, dynamic>.from(row));
      }

      notifyListeners();
    } catch (_) {
      // Graceful offline fallback
    }
  }

  Future<void> logSteps(int additionalSteps) async {
    _checkDailyReset();
    _stepsToday += additionalSteps;
    _distanceKmToday = double.parse((_stepsToday * 0.00075).toStringAsFixed(2));
    _weeklySteps[DateTime.now().weekday] = _stepsToday;
    notifyListeners();

    try {
      final user = SupabaseConfig.client.auth.currentUser;
      if (user != null) {
        final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
        await SupabaseConfig.client.from('daily_activities').upsert({
          'user_id': user.id,
          'activity_date': today,
          'steps': _stepsToday,
          'active_calories': _activeCaloriesToday,
          'distance_km': _distanceKmToday,
        }, onConflict: 'user_id, activity_date');
      }
    } catch (_) {}
  }

  Future<void> saveWorkoutPlan(WorkoutPlan plan) async {
    _customPlans.insert(0, plan);
    notifyListeners();

    try {
      final user = SupabaseConfig.client.auth.currentUser;
      if (user != null) {
        await SupabaseConfig.client.from('workout_plans').insert({
          'user_id': user.id,
          'name': plan.name,
          'category': plan.category,
          'exercises': plan.exercises.map((e) => e.toJson()).toList(),
        });
      }
    } catch (_) {}
  }

  Future<void> logCompletedWorkout({
    required String title,
    required String exerciseName,
    int sets = 3,
    int reps = 10,
    double weightKg = 0.0,
    int caloriesBurned = 350,
  }) async {
    _checkDailyReset();
    _activeCaloriesToday += caloriesBurned;

    final entry = {
      'title': title,
      'exercise_name': exerciseName,
      'sets': sets,
      'reps': reps,
      'weight_kg': weightKg,
      'logged_at': DateTime.now().toIso8601String(),
    };
    _todayWorkouts.insert(0, entry);
    notifyListeners();

    try {
      final user = SupabaseConfig.client.auth.currentUser;
      if (user != null) {
        final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
        await SupabaseConfig.client.from('workout_logs').insert({
          'user_id': user.id,
          'title': title,
          'exercise_name': exerciseName,
          'sets': sets,
          'reps': reps,
          'weight_kg': weightKg,
        });

        await SupabaseConfig.client.from('daily_activities').upsert({
          'user_id': user.id,
          'activity_date': today,
          'steps': _stepsToday,
          'active_calories': _activeCaloriesToday,
          'distance_km': _distanceKmToday,
        }, onConflict: 'user_id, activity_date');
      }
    } catch (_) {}
  }

  void updateCalorieGoal(int goal) {
    _dailyCalorieGoal = goal;
    notifyListeners();
  }
}
