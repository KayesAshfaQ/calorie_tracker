import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class DateSelector extends StatelessWidget {
  const DateSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, size: 16, color: AppTheme.textDark),
            onPressed: () {},
          ),
          Row(
            children: [
              Text(
                'Today, Dec 22',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark,
                    ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.calendar_today_outlined, size: 18, color: AppTheme.textDark),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, size: 16, color: AppTheme.textLight),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
