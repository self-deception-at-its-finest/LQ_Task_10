import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task10/pages/counter_page.dart';
import 'dart:math';


void main() {
  testWidgets('test increment functionality', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: CounterPage(title: 'Counter App Home Page')),
    );
    final incrementButton = find.byKey(const Key('increment'));
    final counterLabel = find.byKey(const Key('counterText'));
    final random = Random();
    int value = random.nextInt(10);

    for(int i = 0; i < value; i++){
      await tester.tap(incrementButton);
    }

    await tester.pump(const Duration(seconds: 2));
    final counterText = tester.widget<Text>(counterLabel);
    expect(counterText.data, 'Counter: $value');
    
  });
}