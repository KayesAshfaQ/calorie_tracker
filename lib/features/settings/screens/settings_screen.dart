import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/services/local_storage_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../home/providers/home_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeProvider>(context);

    final String name = LocalStorageService.getString('name') ?? 'User';
    final String gender = LocalStorageService.getString('gender') ?? 'Male';
    final int heightCm = LocalStorageService.getInt('heightCm') ?? 170;
    final int weightKg = LocalStorageService.getInt('weightKg') ?? 70;
    final int targetWeightKg = LocalStorageService.getInt('targetWeightKg') ?? 65;
    final String goalPreference = LocalStorageService.getString('goalPreference') ?? 'Lose Weight';
    final String dietType = LocalStorageService.getString('dietType') ?? 'Classic';
    final String activityLevel = LocalStorageService.getString('activityLevel') ?? 'Moderately Active';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Settings & Profile',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Header Card
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppTheme.primaryGreen.withValues(alpha: 0.15),
                    child: Text(
                      name.isNotEmpty ? name[0].toUpperCase() : 'U',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryGreen,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$gender • $heightCm cm • $weightKg kg',
                          style: const TextStyle(fontSize: 13, color: AppTheme.textLight),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Section: Nutrition Target
            const Text(
              'Nutrition Targets',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildSettingRow(
                    icon: Icons.local_fire_department_rounded,
                    iconColor: Colors.orange,
                    title: 'Daily Calorie Target',
                    value: '${homeProvider.dailyCalories} kcal',
                  ),
                  const Divider(height: 20),
                  _buildSettingRow(
                    icon: Icons.monitor_weight_outlined,
                    iconColor: AppTheme.primaryGreen,
                    title: 'Target Weight',
                    value: '$targetWeightKg kg',
                  ),
                  const Divider(height: 20),
                  _buildSettingRow(
                    icon: Icons.pie_chart_outline_rounded,
                    iconColor: Colors.purple,
                    title: 'Macro Goals',
                    value: 'C: ${homeProvider.carbsGrams}g  P: ${homeProvider.proteinGrams}g  F: ${homeProvider.fatGrams}g',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Section: Preferences
            const Text(
              'Preferences & Goals',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildSettingRow(
                    icon: Icons.flag_outlined,
                    iconColor: Colors.blueAccent,
                    title: 'Primary Goal',
                    value: goalPreference,
                  ),
                  const Divider(height: 20),
                  _buildSettingRow(
                    icon: Icons.restaurant_menu_rounded,
                    iconColor: Colors.teal,
                    title: 'Dietary Preference',
                    value: dietType,
                  ),
                  const Divider(height: 20),
                  _buildSettingRow(
                    icon: Icons.directions_run_rounded,
                    iconColor: Colors.indigo,
                    title: 'Activity Level',
                    value: activityLevel,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Version info
            const Center(
              child: Text(
                'Calorie Tracker v1.0.0 (MVP)',
                style: TextStyle(fontSize: 12, color: AppTheme.textLight),
              ),
            ),
            const SizedBox(height: 80), // Padding above bottom bar
          ],
        ),
      ),
    );
  }

  Widget _buildSettingRow({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20, color: iconColor),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppTheme.textDark,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppTheme.textLight,
          ),
        ),
      ],
    );
  }
}
