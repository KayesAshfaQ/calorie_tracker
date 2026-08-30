import 'package:flutter/material.dart';

class SetupProvider extends ChangeNotifier {
  String name = '';
  String gender = 'Male';
  DateTime birthday = DateTime.now().subtract(const Duration(days: 365 * 25)); // Default to 25 yrs ago
  int heightCm = 170;
  int weightKg = 70;
  int targetWeightKg = 65;
  String goalPreference = 'Lose Weight';
  String activityLevel = 'Moderately Active';
  String dietType = 'Classic';

  void updateName(String val) {
    name = val;
    notifyListeners();
  }

  void updateGender(String val) {
    gender = val;
    notifyListeners();
  }

  void updateBirthday(DateTime val) {
    birthday = val;
    notifyListeners();
  }

  void updateHeight(int val) {
    heightCm = val;
    notifyListeners();
  }

  void updateWeight(int val) {
    weightKg = val;
    notifyListeners();
  }

  void updateTargetWeight(int val) {
    targetWeightKg = val;
    notifyListeners();
  }

  void updateGoalPreference(String val) {
    goalPreference = val;
    notifyListeners();
  }

  void updateActivityLevel(String val) {
    activityLevel = val;
    notifyListeners();
  }

  void updateDietType(String val) {
    dietType = val;
    notifyListeners();
  }

  bool get isNameValid => name.trim().isNotEmpty;
}
