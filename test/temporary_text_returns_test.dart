import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task10/pages/counter_page.dart';


void main() {
  testWidgets('temporary text can be returned', (tester) async {
  await tester.pumpWidget(
    const MaterialApp(
      home: CounterPage(
        title: 'Counter',
        enableDelayedText: false, // 🔴 ВАЖНО
      ),
    ),
  );

  await tester.tap(find.byKey(const Key('removeTextButton')));
  await tester.pump();

  await tester.tap(find.byKey(const Key('returnTextButton')));
  await tester.pump();

  expect(find.byKey(const Key('temporaryText')), findsOneWidget);
});
}