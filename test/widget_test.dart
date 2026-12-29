import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rotating_square/main.dart';

void main() {
  testWidgets('Square rotates continuously', (tester) async {
    await tester.pumpWidget(const RotatingSquareApp());
    final rotation = find.byKey(const ValueKey('rotating-square'));
    expect(rotation, findsOneWidget);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    final turns = tester.widget<RotationTransition>(rotation).turns.value;
    expect(turns, closeTo(0.25, 0.02));
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
