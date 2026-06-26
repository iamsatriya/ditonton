import 'package:ditonton/presentation/widgets/heading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Heading should display the given title',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Heading(title: 'Movies'))),
    );

    expect(find.text('Movies'), findsOneWidget);
  });
}
