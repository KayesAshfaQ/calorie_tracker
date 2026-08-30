import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/home_provider.dart';
import '../../tracker/screens/tracker_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      const TrackerScreen(),
      const Center(child: Text('Settings')), // Placeholder for other features
    ];

    return Consumer<HomeProvider>(
      builder: (context, homeProvider, child) {
        return Scaffold(
          body: pages[homeProvider.currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: homeProvider.currentIndex,
            onTap: homeProvider.setIndex,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.track_changes),
                label: 'Tracker',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: 'Settings',
              ),
            ],
          ),
        );
      },
    );
  }
}
