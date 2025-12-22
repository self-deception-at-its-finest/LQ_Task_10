import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task10/pages/long_list_page.dart';

void main() {
 
  testWidgets('test scroll until visible', (tester) async {
     final items = List<String>.generate(10000, (i) => 'Item $i');

    await tester.pumpWidget(
      MaterialApp(
        home: LongListPage(items: items),
      ),
    );

    final targetItem = find.byKey(const Key('item_50_text'));
    final scrollable = find.byType(Scrollable);

    await tester.scrollUntilVisible(
      targetItem,
      300.0,
      scrollable: scrollable,
    );

    await tester.pumpAndSettle();
    
    expect(targetItem, findsOneWidget);
  });
}
    
