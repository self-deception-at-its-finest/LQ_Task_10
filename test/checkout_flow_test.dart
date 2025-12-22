import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task10/pages/product_page.dart';

void main() {
  testWidgets('test checkout workflow', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ProductPage()),
    );

    final addToCartButton = find.byKey(const Key('addToCart_1'));
    final cartBadge = find.byKey(const Key('cartBadge'));

    expect(cartBadge, findsOneWidget);
    
    await tester.tap(addToCartButton);
    await tester.pump(); // 🔴 ОБЯЗАТЕЛЬНО

    final badgeText = tester.widget<Text>(cartBadge);
    expect(badgeText.data, '1');
  });
}