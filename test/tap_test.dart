import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task10/pages/counter_page.dart';

void main() {
 
  testWidgets('tap — Button Submit shows SnackBar', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: CounterPage(title: 'Counter App Home Page')),
    );
    final submitButton = find.byKey(const Key('submitButton'));
    expect(submitButton, findsOneWidget);

    await tester.tap(submitButton);
    await tester.pump(const Duration(seconds: 2));

    expect(find.text('Button tapped!'), findsOneWidget); 
    
  });
}