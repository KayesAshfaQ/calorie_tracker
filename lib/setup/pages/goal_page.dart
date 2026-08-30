import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../setup_provider.dart';

class GoalPage extends StatelessWidget {
  const GoalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SetupProvider>(context);
    final goals = ['Lose Weight', 'Maintain Weight', 'Gain Weight', 'Build Muscle'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),
          const Text(
            "What's your primary goal?",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 32),
          ...goals.map((goal) => Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: GestureDetector(
                  onTap: () => provider.updateGoalPreference(goal),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: provider.goalPreference == goal
                          ? const Color(0xFFF3FAEB)
                          : Colors.grey[50],
                      border: Border.all(
                        color: provider.goalPreference == goal
                            ? const Color(0xFF88C946)
                            : Colors.transparent,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          goal,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (provider.goalPreference == goal)
                          const Icon(
                            Icons.check,
                            color: Color(0xFF88C946),
                          ),
                      ],
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
