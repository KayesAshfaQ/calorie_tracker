import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../providers/home_provider.dart';

class MainCalorieRing extends StatelessWidget {
  const MainCalorieRing({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeProvider>(context);
    
    // Mock data for eaten and burned (can be made dynamic later)
    const int eaten = 1634;
    const int burned = 265;
    
    // Target from local storage (via provider)
    final int target = homeProvider.dailyCalories;
    
    // Calculate remaining
    int left = target - eaten + burned;
    if (left < 0) left = 0;
    
    // Calculate progress
    double progress = eaten / (target + burned);
    if (progress > 1.0) progress = 1.0;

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
                      '$left',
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
          
          // Burned
          Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.local_fire_department, size: 14, color: Colors.orange),
                  const SizedBox(width: 4),
                  Text('Burned', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '$burned',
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
