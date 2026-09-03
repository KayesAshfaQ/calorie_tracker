import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../tracker/providers/tracker_provider.dart';
import '../widgets/food_entry_row.dart';

class FoodLogPage extends StatelessWidget {
  const FoodLogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Food Logs', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark)),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppTheme.textDark),
          onPressed: () => context.pop(),
        ),
      ),
      body: Consumer<TrackerProvider>(
        builder: (context, tracker, child) {
          final meals = tracker.dailyMeals.reversed.toList();
          
          if (meals.isEmpty) {
            return const Center(
              child: Text(
                'No food logged yet.',
                style: TextStyle(
                  color: AppTheme.textLight,
                  fontSize: 16,
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.only(top: 8.0, bottom: 32.0),
            itemCount: meals.length,
            separatorBuilder: (context, index) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Divider(
                color: Colors.grey[200],
                height: 1,
                thickness: 1,
              ),
            ),
            itemBuilder: (context, index) {
              final entry = meals[index];
              return FoodEntryRow(
                entry: entry,
                onDelete: () {
                  tracker.deleteMeal(entry.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${entry.foodName} deleted'),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: AppTheme.textDark,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
