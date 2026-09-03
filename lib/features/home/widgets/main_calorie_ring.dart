import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../providers/home_provider.dart';
import '../../tracker/providers/tracker_provider.dart';

class MainCalorieRing extends StatelessWidget {
  const MainCalorieRing({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeProvider>(context);
    final trackerProvider = Provider.of<TrackerProvider>(context);
    
    // Actual data for eaten from TrackerProvider
    final int eaten = trackerProvider.totalCaloriesEaten;
    
    // Target from local storage (via provider)
    final int target = homeProvider.dailyCalories;
    
    // Calculate remaining
    final int remaining = math.max(0, target - eaten);
    
    // Calculate progress ratio: Eaten / Target
    final double progress = target > 0 ? (eaten / target).clamp(0.0, 1.0) : 0.0;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Eaten
          Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.restaurant, size: 14, color: AppTheme.primaryGreen),
                  const SizedBox(width: 4),
                  Text('Eaten', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '$eaten',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textDark),
              ),
              const Text('kcal', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
            ],
          ),
          
          // Main Ring
          SizedBox(
            width: 140,
            height: 140,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 10,
                  backgroundColor: Colors.grey[200],
                  valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryGreen),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$remaining',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const Text(
                      'kcal left',
                      style: TextStyle(
                        color: AppTheme.textLight,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Target
          Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.flag_outlined, size: 14, color: AppTheme.textLight),
                  const SizedBox(width: 4),
                  Text('Target', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '$target',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textDark),
              ),
              const Text('kcal', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
