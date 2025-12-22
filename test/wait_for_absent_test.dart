import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task10/pages/counter_page.dart';

void main() {
 
  testWidgets('test wait for widget absent', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: CounterPage(title: 'Counter App Home Page')),
    );
    final tempText = find.byKey(const Key('temporaryText'));
    final removeTempTextButton = find.byKey(const Key('removeTextButton'));

    expect(tempText, findsOneWidget);
    await tester.tap(removeTempTextButton);
    await tester.pump(const Duration(seconds: 2));
    expect(tempText, findsNothing);
  });
}