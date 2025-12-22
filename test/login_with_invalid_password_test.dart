import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task10/main.dart';
import 'package:faker/faker.dart';

void main() {
 
  testWidgets('test login with invalid password', (tester)  async {
    await tester.pumpWidget(const MyApp());
    final faker = Faker();

    final emailinput = find.byKey(const Key('emailField'));
    final passwordInput = find.byKey(const Key('passwordField'));
    final loginButton = find.byKey(const Key('loginButton'));
    final errorMsg = find.byKey(const Key('errorText'));

    await tester.enterText(emailinput, 'test@example.com');
    await tester.enterText(passwordInput, faker.internet.password());
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    expect(errorMsg, findsOneWidget);
  });
}