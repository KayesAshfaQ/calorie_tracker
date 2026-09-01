import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class ActivitySummary extends StatelessWidget {
  const ActivitySummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(
            'Burned',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.textLight,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.directions_walk, size: 16, color: AppTheme.textLight),
                      const SizedBox(width: 4),
                      Text('Walking', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '100',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                  ),
                  const Text('kcal', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
                ],
              ),
            ),
            Container(width: 1, height: 40, color: Colors.grey[200]),
            Expanded(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.fitness_center, size: 16, color: Colors.orange),
                          const SizedBox(width: 4),
                          Text('Activity', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '165',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textDark),
                      ),
                      const Text('kcal', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
                    ],
                  ),
                  Positioned(
                    right: 20,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTheme.primaryGreen.withOpacity(0.8),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.add, color: Colors.white),
                        onPressed: () {},
                        iconSize: 20,
                        padding: const EdgeInsets.all(8),
                        constraints: const BoxConstraints(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
