import 'dart:convert';

class FoodEntry {
  final String id;
  final String foodName;
  final int calories;
  final double proteinG;
  final double carbsG;
  final double fatG;
  final String servingSize;
  final String mealType;
  final DateTime timestamp;

  FoodEntry({
    required this.id,
    required this.foodName,
    required this.calories,
    required this.proteinG,
    required this.carbsG,
    required this.fatG,
    required this.servingSize,
    required this.mealType,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'food_name': foodName,
      'calories': calories,
      'protein_g': proteinG,
      'carbs_g': carbsG,
      'fat_g': fatG,
      'serving_size': servingSize,
      'meal_type': mealType,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory FoodEntry.fromMap(Map<String, dynamic> map) {
    return FoodEntry(
      id: map['id'] ?? '',
      foodName: map['food_name'] ?? '',
      calories: map['calories']?.toInt() ?? 0,
      proteinG: (map['protein_g'] ?? 0.0).toDouble(),
      carbsG: (map['carbs_g'] ?? 0.0).toDouble(),
      fatG: (map['fat_g'] ?? 0.0).toDouble(),
      servingSize: map['serving_size'] ?? '',
      mealType: map['meal_type'] ?? 'Snack',
      timestamp: DateTime.tryParse(map['timestamp'] ?? '') ?? DateTime.now(),
    );
  }

  String toJson() => json.encode(toMap());

  factory FoodEntry.fromJson(String source) => FoodEntry.fromMap(json.decode(source));
}
