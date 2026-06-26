import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dummy_data/dummy_objects.dart';

void main() {
  Widget _makeTestableWidget(Widget body) {
    return MaterialApp(
      home: Scaffold(body: body),
      onGenerateRoute: (settings) =>
          MaterialPageRoute(builder: (_) => const Scaffold()),
    );
  }

  testWidgets('TvCard should display name and overview',
      (WidgetTester tester) async {
    await tester.pumpWidget(_makeTestableWidget(TvCard(testTv)));

    expect(find.text(testTv.name!), findsOneWidget);
    expect(find.text(testTv.overview!), findsOneWidget);
    expect(find.byType(InkWell), findsOneWidget);
  });

  testWidgets('TvCard should navigate when tapped',
      (WidgetTester tester) async {
    await tester.pumpWidget(_makeTestableWidget(TvCard(testTv)));

    await tester.tap(find.byType(InkWell));
    await tester.pumpAndSettle();
  });
}
