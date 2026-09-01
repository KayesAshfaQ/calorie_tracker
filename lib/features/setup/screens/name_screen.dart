import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../setup_provider.dart';

class NameScreen extends StatelessWidget {
  const NameScreen({super.key});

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
            "What's your name?",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 32),
          TextFormField(
            initialValue: provider.name,
            onChanged: provider.updateName,
            decoration: InputDecoration(
              hintText: 'Enter your first name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.grey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xFF88C946),
                  width: 2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
