// This is a basic Flutter widget test for the Dice Roller app.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dice_roller/main.dart';

void main() {
  testWidgets('Dice roller button test', (WidgetTester tester) async {
    // Build the DiceRollerApp and trigger a frame.
    await tester.pumpWidget(DiceRollerApp());

    // Verify that the initial dice face is displayed.
    expect(find.byType(Image), findsOneWidget);

    // Find the button and tap it.
    final rollButton = find.text('Roll Dice');
    expect(rollButton, findsOneWidget);

    await tester.tap(rollButton);
    await tester.pump();

    // Verify that the dice face updates (mock test since dice rolls are random).
    expect(find.byType(Image), findsOneWidget);
  });
}
