import 'package:flutter_test/flutter_test.dart';

import 'package:calorie_tracker/main.dart';
import 'package:provider/provider.dart';
import 'package:calorie_tracker/features/home/providers/home_provider.dart';
import 'package:calorie_tracker/features/tracker/providers/tracker_provider.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => HomeProvider()),
          ChangeNotifierProvider(create: (_) => TrackerProvider()),
        ],
        child: const CalorieTrackerApp(),
      ),
    );

    // Verify that the title is present
    expect(find.text('Calorie Tracker'), findsOneWidget);
  });
}
