import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_ruler_picker/simple_ruler_picker.dart';
import '../setup_provider.dart';

class WeightPage extends StatelessWidget {
  const WeightPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SetupProvider>(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),
          const Text(
            "What's your weight?",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "This will be your starting point.",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 64),
          Center(
            child: Text(
              '${provider.weightKg} kg',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Color(0xFF88C946),
              ),
            ),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: SimpleRulerPicker(
              minValue: 30,
              maxValue: 250,
              initialValue: provider.weightKg,
              onValueChanged: (value) {
                provider.updateWeight(value);
              },
            ),
          ),
        ],
      ),
    );
  }
}
