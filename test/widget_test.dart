import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sani3y/app/app.dart';

import 'package:sani3y/main.dart'; // Changed from armad_flutter_app

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const Sani3yApp()); // Changed from MyApp

    // Verify that our app starts
    expect(find.text('Sani3y'), findsOneWidget);
  });
}