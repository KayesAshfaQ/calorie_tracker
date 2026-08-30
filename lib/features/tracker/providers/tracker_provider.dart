import 'package:flutter/material.dart';

class TrackerProvider with ChangeNotifier {
  int _totalCalories = 0;

  int get totalCalories => _totalCalories;

  void addCalories(int calories) {
    _totalCalories += calories;
    notifyListeners();
  }
}
