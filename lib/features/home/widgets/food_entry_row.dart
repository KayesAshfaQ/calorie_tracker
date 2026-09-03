import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../logging/models/food_entry.dart';

class FoodEntryRow extends StatelessWidget {
  final FoodEntry entry;
  final VoidCallback? onDelete;

  const FoodEntryRow({
    super.key,
    required this.entry,
    this.onDelete,
  });

  String _getEmojiForMealType(String mealType) {
    switch (mealType.toLowerCase()) {
      case 'breakfast':
        return '🥪';
      case 'lunch':
        return '🍚';
      case 'dinner':
        return '🥗';
      default:
        return '🍡';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
      child: Row(
        children: [
          // Meal Icon using Emoji
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              _getEmojiForMealType(entry.mealType),
              style: const TextStyle(fontSize: 24),
            ),
          ),
          const SizedBox(width: 16),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.foodName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '${entry.calories} kcal • ${entry.servingSize} • ${entry.mealType}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textLight,
                  ),
                ),
              ],
            ),
          ),

          // Action button
          if (onDelete != null)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
              onPressed: onDelete,
            )
          else
            const Icon(Icons.chevron_right, color: AppTheme.textLight),
        ],
      ),
    );
  }
}
