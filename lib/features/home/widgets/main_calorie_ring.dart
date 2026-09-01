import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class MainCalorieRing extends StatelessWidget {
  const MainCalorieRing({super.key});

  @override
  Widget build(BuildContext context) {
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
              const Text(
                '1634',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textDark),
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
                  value: 0.6,
                  strokeWidth: 10,
                  backgroundColor: Colors.grey[200],
                  valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryGreen),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      '1190',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark,
                      ),
                    ),
                    Text(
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
              const Text(
                '265',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textDark),
              ),
              const Text('kcal', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
