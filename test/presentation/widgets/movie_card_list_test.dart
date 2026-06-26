import 'package:ditonton/presentation/widgets/movie_card_list.dart';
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

  testWidgets('MovieCard should display title and overview',
      (WidgetTester tester) async {
    await tester.pumpWidget(_makeTestableWidget(MovieCard(testMovie)));

    expect(find.text(testMovie.title!), findsOneWidget);
    expect(find.text(testMovie.overview!), findsOneWidget);
    expect(find.byType(InkWell), findsOneWidget);
  });

  testWidgets('MovieCard should navigate when tapped',
      (WidgetTester tester) async {
    await tester.pumpWidget(_makeTestableWidget(MovieCard(testMovie)));

    await tester.tap(find.byType(InkWell));
    await tester.pumpAndSettle();
  });
}
