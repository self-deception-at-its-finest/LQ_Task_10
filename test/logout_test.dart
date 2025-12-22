import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task10/main.dart';

void main() {
 
  testWidgets('test login with valid creds', (tester)  async {
    await tester.pumpWidget(const MyApp());

    final emailinput = find.byKey(const Key('emailField'));
    final passwordInput = find.byKey(const Key('passwordField'));
    final loginButton = find.byKey(const Key('loginButton'));
    final logoutButton = find.byKey(const Key('logoutButton'));

    await tester.enterText(emailinput, 'test@example.com');
    await tester.enterText(passwordInput, 'password123');
    await tester.tap(loginButton);
    await tester.pumpAndSettle();
    expect(find.text('Home Page'), findsOneWidget);
    
    await tester.tap(logoutButton);
    await tester.pumpAndSettle();
    expect(loginButton, findsOneWidget);
    expect(emailinput, findsOneWidget);
    expect(passwordInput, findsOneWidget);
  });
}