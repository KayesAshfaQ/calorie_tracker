import 'package:flutter/material.dart';
import '../widgets/home_header.dart';
import '../widgets/calorie_summary_card.dart';
import '../widgets/meal_list_card.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            // Background Header
            const HomeHeader(),
            
            // Content
            Column(
              children: [
                const SizedBox(height: 100), // Push down to overlap with header
                const CalorieSummaryCard(),
                const SizedBox(height: 16),
                const MealListCard(),
                const SizedBox(height: 32), // Bottom padding
              ],
            ),
          ],
        ),
      ),
    );
  }
}
