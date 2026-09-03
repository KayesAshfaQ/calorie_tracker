import 'package:flutter/material.dart';
import '../../../core/services/local_storage_service.dart';
import '../../logging/models/food_entry.dart';

class TrackerProvider with ChangeNotifier {
  List<FoodEntry> _dailyMeals = [];
  final DateTime _currentDate = DateTime.now();

  List<FoodEntry> get dailyMeals => _dailyMeals;
  DateTime get currentDate => _currentDate;

  TrackerProvider() {
    _loadMealsForDate(_currentDate);
  }

  void _loadMealsForDate(DateTime date) {
    final entriesStr = LocalStorageService.getDailyMeals(date);
    _dailyMeals = entriesStr.map((str) => FoodEntry.fromJson(str)).toList();
    notifyListeners();
  }

  void _saveMealsForDate(DateTime date) {
    final entriesStr = _dailyMeals.map((entry) => entry.toJson()).toList();
    LocalStorageService.saveDailyMeals(date, entriesStr);
  }

  int get totalCaloriesEaten {
    return _dailyMeals.fold(0, (sum, entry) => sum + entry.calories);
  }

  double get totalProtein {
    return _dailyMeals.fold(0.0, (sum, entry) => sum + entry.proteinG);
  }

  double get totalCarbs {
    return _dailyMeals.fold(0.0, (sum, entry) => sum + entry.carbsG);
  }

  double get totalFat {
    return _dailyMeals.fold(0.0, (sum, entry) => sum + entry.fatG);
  }

  void addMeal(FoodEntry entry) {
    _dailyMeals.add(entry);
    _saveMealsForDate(_currentDate);
    notifyListeners();
  }

  void deleteMeal(String id) {
    _dailyMeals.removeWhere((entry) => entry.id == id);
    _saveMealsForDate(_currentDate);
    notifyListeners();
  }
}
