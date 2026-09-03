import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class MealItemRow extends StatelessWidget {
  final String title;
  final String iconEmoji;
  final int currentKcal;
  final int totalKcal;
  final bool isCompleted;

  const MealItemRow({
    super.key,
    required this.title,
    required this.iconEmoji,
    required this.currentKcal,
    required this.totalKcal,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    double progress = currentKcal / totalKcal;
    if (progress > 1.0) progress = 1.0;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
      child: Row(
        children: [
          // Meal Icon placeholder using Emoji
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              iconEmoji,
              style: const TextStyle(fontSize: 24),
            ),
          ),
          const SizedBox(width: 16),
          
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (isCompleted)
                      const Icon(Icons.check_circle, color: AppTheme.primaryGreen, size: 16),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 6,
                          backgroundColor: Colors.grey[200],
                          valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryGreen),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 3,
                      child: Text(
                        '$currentKcal / $totalKcal kcal',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textLight,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Action button
          if (isCompleted)
            const Icon(Icons.chevron_right, color: AppTheme.textLight)
          else
            Container(
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen.withValues(alpha: 0.8),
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
        ],
      ),
    );
  }
}
