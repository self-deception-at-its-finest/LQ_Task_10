import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task10/pages/counter_page.dart';


void main() {
testWidgets('delayed text does not appear when disabled', (tester) async {
  await tester.pumpWidget(
    const MaterialApp(
      home: CounterPage(
        title: 'Counter',
        enableDelayedText: false,
      ),
    ),
  );

  await tester.pump(const Duration(seconds: 3));

  expect(find.byKey(const Key('delayedText')), findsNothing);
});
}