import 'package:calorie_tracker/features/home/providers/home_provider.dart';
import 'package:calorie_tracker/features/home/screens/home_screen.dart';
import 'package:calorie_tracker/features/home/widgets/calorie_summary_card.dart';
import 'package:calorie_tracker/features/home/widgets/main_calorie_ring.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('MainCalorieRing displays eaten, target, remaining and no burned metric', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ChangeNotifierProvider(
            create: (_) => HomeProvider(),
            child: const MainCalorieRing(),
          ),
        ),
      ),
    );

    // Verify Eaten and Target are displayed
    expect(find.text('Eaten'), findsOneWidget);
    expect(find.text('Target'), findsOneWidget);
    expect(find.text('kcal left'), findsOneWidget);

    // Verify Burned metric is completely removed
    expect(find.text('Burned'), findsNothing);
  });

  testWidgets('CalorieSummaryCard does not contain activity or burned summary', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ChangeNotifierProvider(
            create: (_) => HomeProvider(),
            child: const SingleChildScrollView(
              child: CalorieSummaryCard(),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Burned'), findsNothing);
    expect(find.text('Activity'), findsNothing);
    expect(find.text('Walking'), findsNothing);
  });

  testWidgets('HomeScreen 3-item navigation and center FAB bottom sheet', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider(
          create: (_) => HomeProvider(),
          child: const HomeScreen(),
        ),
      ),
    );

    // Verify nav items
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);

    // Tap FAB to open modal bottom sheet
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    // Verify AIInputDialog is displayed
    expect(find.text('Log Meal with AI'), findsOneWidget);
    expect(find.text('Text Prompt'), findsOneWidget);
    expect(find.text('Meal Photo'), findsOneWidget);
  });
}

