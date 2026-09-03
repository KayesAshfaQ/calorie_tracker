import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../logging/screens/ai_input_dialog.dart';
import '../../settings/screens/settings_screen.dart';
import '../providers/home_provider.dart';
import 'home_tab.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openAiInputDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AIInputDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeTab(),
      const SettingsScreen(),
    ];

    return Consumer<HomeProvider>(
      builder: (context, homeProvider, child) {
        final activeIndex = homeProvider.currentIndex < pages.length
            ? homeProvider.currentIndex
            : 0;

        return Scaffold(
          body: pages[activeIndex],
          floatingActionButton: FloatingActionButton(
            onPressed: () => _openAiInputDialog(context),
            backgroundColor: AppTheme.primaryGreen,
            elevation: 4,
            shape: const CircleBorder(),
            tooltip: 'AI Meal Log',
            child: const Icon(Icons.add, color: Colors.white, size: 30),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: BottomAppBar(
            elevation: 8,
            color: Colors.white,
            shape: const CircularNotchedRectangle(),
            notchMargin: 8.0,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            height: 64,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left Item: Home
                _buildNavItem(
                  context: context,
                  icon: Icons.home_rounded,
                  label: 'Home',
                  isSelected: activeIndex == 0,
                  onTap: () => homeProvider.setIndex(0),
                ),

                // Right Item: Settings
                _buildNavItem(
                  context: context,
                  icon: Icons.settings_rounded,
                  label: 'Settings',
                  isSelected: activeIndex == 1,
                  onTap: () => homeProvider.setIndex(1),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final color = isSelected ? AppTheme.primaryGreen : AppTheme.textLight;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
