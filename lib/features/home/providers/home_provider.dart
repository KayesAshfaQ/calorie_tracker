import 'package:flutter/material.dart';
import '../../../core/services/local_storage_service.dart';

class HomeProvider with ChangeNotifier {
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  int _dailyCalories = 2000;
  int _carbsGrams = 250;
  int _proteinGrams = 150;
  int _fatGrams = 60;

  int get dailyCalories => _dailyCalories;
  int get carbsGrams => _carbsGrams;
  int get proteinGrams => _proteinGrams;
  int get fatGrams => _fatGrams;

  HomeProvider() {
    _loadCalorieData();
  }

  void _loadCalorieData() {
    _dailyCalories = LocalStorageService.getInt('dailyCalories') ?? 2000;
    _carbsGrams = LocalStorageService.getInt('carbsGrams') ?? 250;
    _proteinGrams = LocalStorageService.getInt('proteinGrams') ?? 150;
    _fatGrams = LocalStorageService.getInt('fatGrams') ?? 60;
    notifyListeners();
  }

  void setIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }
}
