import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task10/main.dart';


void main() {
  testWidgets('test login with empty fields', (tester)  async {
    await tester.pumpWidget(const MyApp());

    final loginButton = find.byKey(const Key('loginButton'));
    final validationMsg = find.byKey(const Key('errorText'));

    await tester.tap(loginButton);
    await tester.pumpAndSettle();
    expect(validationMsg, findsOneWidget);
  });
}