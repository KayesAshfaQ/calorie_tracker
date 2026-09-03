import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../tracker/providers/tracker_provider.dart';
import 'food_entry_row.dart';

class FoodEntryCard extends StatelessWidget {
  const FoodEntryCard({super.key});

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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20.0, 16.0, 16.0, 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Logs',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    context.push('/food-logs');
                  },
                  child: const Text(
                    'View all',
                    style: TextStyle(
                      color: AppTheme.primaryGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          _buildDivider(),
          
          Consumer<TrackerProvider>(
            builder: (context, tracker, child) {
              final meals = tracker.dailyMeals.reversed.toList();
              
              if (meals.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(32.0),
                  child: Center(
                    child: Text(
                      'No food logged yet.\nTap + to add!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppTheme.textLight,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              }

              final displayMeals = meals.take(8).toList();
              
              return Column(
                children: List.generate(displayMeals.length, (index) {
                  final isLast = index == displayMeals.length - 1;
                  return Column(
                    children: [
                      FoodEntryRow(entry: displayMeals[index]),
                      if (!isLast) _buildDivider(),
                    ],
                  );
                }),
              );
            },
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
