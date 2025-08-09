import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glowscan_app/main.dart';

void main() {
  testWidgets('App starts and renders', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // Wrap MyApp in a ProviderScope for Riverpod tests.
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    // You can add verification tests here later.
    // For now, this just confirms the app doesn't crash on startup.
    expect(find.byType(MyApp), findsOneWidget);
  });
}
