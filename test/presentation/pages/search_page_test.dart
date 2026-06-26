import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/pages/search_page.dart';
import 'package:ditonton/presentation/provider/movie_search_notifier.dart';
import 'package:ditonton/presentation/provider/tv_search_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../../dummy_data/dummy_objects.dart';
import 'search_page_test.mocks.dart';

@GenerateMocks([MovieSearchNotifier, TvSearchNotifier])
void main() {
  late MockMovieSearchNotifier mockMovieNotifier;
  late MockTvSearchNotifier mockTvNotifier;

  setUp(() {
    mockMovieNotifier = MockMovieSearchNotifier();
    mockTvNotifier = MockTvSearchNotifier();
  });

  Widget _makeTestableWidget(Widget body) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<MovieSearchNotifier>.value(
            value: mockMovieNotifier),
        ChangeNotifierProvider<TvSearchNotifier>.value(value: mockTvNotifier),
      ],
      child: MaterialApp(home: body),
    );
  }

  testWidgets('Page should display a TextField and CustomScrollView',
      (WidgetTester tester) async {
    when(mockMovieNotifier.state).thenReturn(RequestState.Empty);
    when(mockMovieNotifier.searchResult).thenReturn(<Movie>[]);
    when(mockTvNotifier.tvSearchState).thenReturn(RequestState.Empty);
    when(mockTvNotifier.searchResult).thenReturn(<Tv>[]);

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));

    expect(find.byType(TextField), findsOneWidget);
    expect(find.byType(CustomScrollView), findsOneWidget);
  });

  testWidgets('Page should display results when data is loaded',
      (WidgetTester tester) async {
    when(mockMovieNotifier.state).thenReturn(RequestState.Loaded);
    when(mockMovieNotifier.searchResult).thenReturn(<Movie>[testMovie]);
    when(mockTvNotifier.tvSearchState).thenReturn(RequestState.Loaded);
    when(mockTvNotifier.searchResult).thenReturn(<Tv>[testTv]);

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));
    await tester.pump();

    expect(find.byType(CustomScrollView), findsOneWidget);
  });

  testWidgets('submitting query should trigger search on both notifiers',
      (WidgetTester tester) async {
    when(mockMovieNotifier.state).thenReturn(RequestState.Empty);
    when(mockMovieNotifier.searchResult).thenReturn(<Movie>[]);
    when(mockTvNotifier.tvSearchState).thenReturn(RequestState.Empty);
    when(mockTvNotifier.searchResult).thenReturn(<Tv>[]);

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));

    await tester.enterText(find.byType(TextField), 'spiderman');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();

    verify(mockMovieNotifier.fetchMovieSearch('spiderman'));
    verify(mockTvNotifier.fetchSearchTvShow('spiderman'));
  });
}
