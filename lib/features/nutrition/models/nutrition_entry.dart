import 'package:equatable/equatable.dart';

class NutritionEntry extends Equatable {
  final String id;
  final String mealName;
  final int calories;
  final double proteinG;
  final double carbsG;
  final double fatsG;
  final DateTime loggedAt;

  const NutritionEntry({
    required this.id,
    required this.mealName,
    required this.calories,
    required this.proteinG,
    required this.carbsG,
    required this.fatsG,
    required this.loggedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'meal_name': mealName,
      'calories': calories,
      'protein_g': proteinG,
      'carbs_g': carbsG,
      'fats_g': fatsG,
      'logged_at': loggedAt.toIso8601String(),
    };
  }

  factory NutritionEntry.fromMap(Map<String, dynamic> map) {
    return NutritionEntry(
      id: map['id'] ?? '',
      mealName: map['meal_name'] ?? '',
      calories: map['calories'] ?? 0,
      proteinG: (map['protein_g'] as num?)?.toDouble() ?? 0.0,
      carbsG: (map['carbs_g'] as num?)?.toDouble() ?? 0.0,
      fatsG: (map['fats_g'] as num?)?.toDouble() ?? 0.0,
      loggedAt: map['logged_at'] != null
          ? DateTime.parse(map['logged_at'])
          : DateTime.now(),
    );
  }

  @override
  List<Object?> get props => [id, mealName, calories, proteinG, carbsG, fatsG, loggedAt];
}
