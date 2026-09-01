class CalorieTargets {
  final double bmr;
  final double tdee;
  final int dailyCalories;
  final int carbsGrams;
  final int proteinGrams;
  final int fatGrams;

  CalorieTargets({
    required this.bmr,
    required this.tdee,
    required this.dailyCalories,
    required this.carbsGrams,
    required this.proteinGrams,
    required this.fatGrams,
  });
}

class CalorieCalculator {
  /// Calculates BMR using the Mifflin-St Jeor Equation
  static double calculateBMR(String gender, int weightKg, int heightCm, int ageYears) {
    if (gender.toLowerCase() == 'male') {
      return (10 * weightKg) + (6.25 * heightCm) - (5 * ageYears) + 5;
    } else {
      return (10 * weightKg) + (6.25 * heightCm) - (5 * ageYears) - 161;
    }
  }

  /// Returns the TDEE multiplier based on activity level
  static double getActivityMultiplier(String activityLevel) {
    switch (activityLevel) {
      case 'Lightly Active':
        return 1.375;
      case 'Moderately Active':
        return 1.55;
      case 'Very Active':
        return 1.725;
      case 'Sedentary':
      default:
        return 1.2;
    }
  }

  /// Returns the calorie adjustment based on the goal
  static int getGoalAdjustment(String goalPreference) {
    switch (goalPreference) {
      case 'Lose Weight':
        return -500;
      case 'Gain Weight':
        return 500;
      case 'Maintain':
      default:
        return 0;
    }
  }

  /// Computes the overall Calorie Targets including macros
  static CalorieTargets calculateTargets({
    required String gender,
    required int weightKg,
    required int heightCm,
    required int ageYears,
    required String activityLevel,
    required String goalPreference,
  }) {
    double bmr = calculateBMR(gender, weightKg, heightCm, ageYears);
    double tdee = bmr * getActivityMultiplier(activityLevel);
    
    int rawCalories = (tdee + getGoalAdjustment(goalPreference)).round();

    // Apply safety thresholds
    int safeCalories = rawCalories;
    if (gender.toLowerCase() == 'male') {
      if (safeCalories < 1500) safeCalories = 1500;
    } else {
      if (safeCalories < 1200) safeCalories = 1200;
    }

    // Macronutrient Ratio Calculation: 50% Carbs, 30% Protein, 20% Fat
    int carbsGrams = ((safeCalories * 0.50) / 4).round();
    int proteinGrams = ((safeCalories * 0.30) / 4).round();
    int fatGrams = ((safeCalories * 0.20) / 9).round();

    return CalorieTargets(
      bmr: bmr,
      tdee: tdee,
      dailyCalories: safeCalories,
      carbsGrams: carbsGrams,
      proteinGrams: proteinGrams,
      fatGrams: fatGrams,
    );
  }
}
