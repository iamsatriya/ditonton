import 'package:ditonton/presentation/widgets/sub_heading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('SubHeading should display title and See More',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SubHeading(title: 'Popular', onTap: () {}),
        ),
      ),
    );

    expect(find.text('Popular'), findsOneWidget);
    expect(find.text('See More'), findsOneWidget);
    expect(find.byIcon(Icons.arrow_forward_ios), findsOneWidget);
  });

  testWidgets('SubHeading should trigger onTap when See More tapped',
      (WidgetTester tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SubHeading(title: 'Popular', onTap: () => tapped = true),
        ),
      ),
    );

    await tester.tap(find.byType(InkWell));
    await tester.pump();

    expect(tapped, true);
  });
}
