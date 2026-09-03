import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import 'meal_item_row.dart';

class MealListCard extends StatelessWidget {
  const MealListCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: AppTheme.cardWhite,
        borderRadius: BorderRadius.circular(24.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          const MealItemRow(
            title: 'Breakfast',
            iconEmoji: '🥪',
            currentKcal: 824,
            totalKcal: 768,
            isCompleted: true,
          ),
          _buildDivider(),
          const MealItemRow(
            title: 'Lunch',
            iconEmoji: '🍚',
            currentKcal: 810,
            totalKcal: 768,
            isCompleted: true,
          ),
          _buildDivider(),
          const MealItemRow(
            title: 'Dinner',
            iconEmoji: '🥗',
            currentKcal: 0,
            totalKcal: 768,
            isCompleted: false,
          ),
          _buildDivider(),
          const MealItemRow(
            title: 'Snacks',
            iconEmoji: '🍡',
            currentKcal: 0,
            totalKcal: 256,
            isCompleted: false,
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Divider(
        color: Colors.grey[200],
        height: 1,
        thickness: 1,
      ),
    );
  }
}
