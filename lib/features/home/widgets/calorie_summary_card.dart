import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import 'date_selector.dart';
import 'main_calorie_ring.dart';
import 'macro_nutrient_rings.dart';
import 'activity_summary.dart';

class CalorieSummaryCard extends StatelessWidget {
  const CalorieSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: AppTheme.cardWhite,
        borderRadius: BorderRadius.circular(24.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          const DateSelector(),
          const MainCalorieRing(),
          const SizedBox(height: 16),
          _buildDivider(),
          const SizedBox(height: 16),
          const MacroNutrientRings(),
          const SizedBox(height: 16),
          _buildDivider(),
          const SizedBox(height: 16),
          const ActivitySummary(),
          const SizedBox(height: 24),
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
