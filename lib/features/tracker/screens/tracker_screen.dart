import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/tracker_provider.dart';

class TrackerScreen extends StatelessWidget {
  const TrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calorie Tracker'),
      ),
      body: Center(
        child: Consumer<TrackerProvider>(
          builder: (context, trackerProvider, child) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Total Calories Consumed:',
                  style: TextStyle(fontSize: 18),
                ),
                Text(
                  '${trackerProvider.totalCalories} kcal',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    trackerProvider.addCalories(100);
                  },
                  child: const Text('Add 100 kcal'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
