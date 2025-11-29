import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodash/main.dart';

void main() {
  testWidgets('Foodash app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FoodashApp());

    // Verify that the app launches
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
