import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:color_rush/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ColorRushApp());

    expect(find.text('COLOR'), findsOneWidget);
    expect(find.text('RUSH'), findsOneWidget);
    expect(find.text('PLAY'), findsOneWidget);
  });
}
