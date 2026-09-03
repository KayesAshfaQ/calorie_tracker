import 'package:calorie_tracker/features/home/providers/home_provider.dart';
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
}

