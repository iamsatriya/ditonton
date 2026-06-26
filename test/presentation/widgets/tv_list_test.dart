import 'package:ditonton/presentation/widgets/tv_list.dart';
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

  testWidgets('TvList should display a horizontal ListView with items',
      (WidgetTester tester) async {
    await tester.pumpWidget(_makeTestableWidget(TvList(testTvList)));

    expect(find.byType(ListView), findsOneWidget);
    expect(find.byType(InkWell), findsOneWidget);
  });

  testWidgets('TvList item should navigate when tapped',
      (WidgetTester tester) async {
    await tester.pumpWidget(_makeTestableWidget(TvList(testTvList)));

    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();
  });
}
