import 'package:ditonton/presentation/widgets/movie_list.dart';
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

  testWidgets('MovieList should display a horizontal ListView with items',
      (WidgetTester tester) async {
    await tester.pumpWidget(_makeTestableWidget(MovieList(testMovieList)));

    expect(find.byType(ListView), findsOneWidget);
    expect(find.byType(InkWell), findsOneWidget);
  });

  testWidgets('MovieList item should navigate when tapped',
      (WidgetTester tester) async {
    await tester.pumpWidget(_makeTestableWidget(MovieList(testMovieList)));

    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();
  });
}
