import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../providers/home_provider.dart';
import '../../tracker/providers/tracker_provider.dart';

class MacroNutrientRings extends StatelessWidget {
  const MacroNutrientRings({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeProvider>(context);
    final trackerProvider = Provider.of<TrackerProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(
            'Eaten',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.textLight,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildMacroRing('Carbs', trackerProvider.totalCarbs.toInt(), homeProvider.carbsGrams, AppTheme.carbColor),
            _buildMacroRing('Protein', trackerProvider.totalProtein.toInt(), homeProvider.proteinGrams, AppTheme.proteinColor),
            _buildMacroRing('Fat', trackerProvider.totalFat.toInt(), homeProvider.fatGrams, AppTheme.fatColor),
          ],
        ),
      ],
    );
  }

  Widget _buildMacroRing(String title, int current, int total, Color color) {
    double progress = total > 0 ? current / total : 0.0;
    if (progress > 1.0) progress = 1.0;
    
    return Column(
      children: [
        SizedBox(
          width: 80,
          height: 80,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CircularProgressIndicator(
                value: progress,
                strokeWidth: 6,
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$current',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark,
                    ),
                  ),
                  Text(
                    '/ $total g',
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppTheme.textLight,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: const TextStyle(
            color: AppTheme.textLight,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
