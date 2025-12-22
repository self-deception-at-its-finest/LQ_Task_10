import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task10/main.dart';

void main() {
 
  testWidgets('verify visibility of navigation buttons', (tester)  async {
    await tester.pumpWidget(const MyApp());

    final emailinput = find.byKey(const Key('emailField'));
    final passwordInput = find.byKey(const Key('passwordField'));
    final loginButton = find.byKey(const Key('loginButton'));

    await tester.enterText(emailinput, 'test@example.com');
    await tester.enterText(passwordInput, 'password123');   
    await tester.tap(loginButton);

    await tester.pumpAndSettle();

    expect(find.text('Home Page'), findsOneWidget);
    expect(find.byKey(const Key('goToCounterButton')), findsOneWidget);
    expect(find.byKey(const Key('goToLongListButton')), findsOneWidget);
    expect(find.byKey(const Key('goToProductsButton')), findsOneWidget);
  });
}