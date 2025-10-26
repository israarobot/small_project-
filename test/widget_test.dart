import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smallproject/main.dart'; 

void main() {
  testWidgets('App loads and shows a random word', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('A random AWESOME idea:'), findsOneWidget);
    expect(find.byType(ElevatedButton), findsOneWidget);

    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();

    expect(find.text('A random AWESOME idea:'), findsOneWidget);
  });
}
