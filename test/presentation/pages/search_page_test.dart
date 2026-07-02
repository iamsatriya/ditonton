import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/pages/search_page.dart';
import 'package:ditonton/presentation/provider/movie_search_notifier.dart';
import 'package:ditonton/presentation/provider/tv_search_notifier.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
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

  testWidgets('Page should display a TextField and two tabs',
      (WidgetTester tester) async {
    when(mockMovieNotifier.state).thenReturn(RequestState.Empty);
    when(mockMovieNotifier.searchResult).thenReturn(<Movie>[]);
    when(mockMovieNotifier.message).thenReturn('');
    when(mockTvNotifier.tvSearchState).thenReturn(RequestState.Empty);
    when(mockTvNotifier.searchResult).thenReturn(<Tv>[]);
    when(mockTvNotifier.message).thenReturn('');

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));

    expect(find.byType(TextField), findsOneWidget);
    expect(find.byType(TabBar), findsOneWidget);
    expect(find.text('Movies'), findsOneWidget);
    expect(find.text('Tv Show'), findsOneWidget);
  });

  testWidgets('Page should display progress indicator when loading',
      (WidgetTester tester) async {
    when(mockMovieNotifier.state).thenReturn(RequestState.Loading);
    when(mockMovieNotifier.searchResult).thenReturn(<Movie>[]);
    when(mockMovieNotifier.message).thenReturn('');
    when(mockTvNotifier.tvSearchState).thenReturn(RequestState.Loading);
    when(mockTvNotifier.searchResult).thenReturn(<Tv>[]);
    when(mockTvNotifier.message).thenReturn('');

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));

    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });

  testWidgets('Movie tab should display results when data is loaded',
      (WidgetTester tester) async {
    when(mockMovieNotifier.state).thenReturn(RequestState.Loaded);
    when(mockMovieNotifier.searchResult).thenReturn(<Movie>[testMovie]);
    when(mockMovieNotifier.message).thenReturn('');
    when(mockTvNotifier.tvSearchState).thenReturn(RequestState.Loaded);
    when(mockTvNotifier.searchResult).thenReturn(<Tv>[testTv]);
    when(mockTvNotifier.message).thenReturn('');

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));
    await tester.pump();

    expect(find.byType(ListView), findsWidgets);
    expect(find.byType(MovieCard), findsOneWidget);
  });

  testWidgets('Tv tab should display results when data is loaded',
      (WidgetTester tester) async {
    when(mockMovieNotifier.state).thenReturn(RequestState.Loaded);
    when(mockMovieNotifier.searchResult).thenReturn(<Movie>[testMovie]);
    when(mockMovieNotifier.message).thenReturn('');
    when(mockTvNotifier.tvSearchState).thenReturn(RequestState.Loaded);
    when(mockTvNotifier.searchResult).thenReturn(<Tv>[testTv]);
    when(mockTvNotifier.message).thenReturn('');

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));

    // Switch to the Tv Show tab.
    await tester.tap(find.text('Tv Show'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(TvCard), findsOneWidget);
  });

  testWidgets('Page should display error message when error',
      (WidgetTester tester) async {
    when(mockMovieNotifier.state).thenReturn(RequestState.Error);
    when(mockMovieNotifier.searchResult).thenReturn(<Movie>[]);
    when(mockMovieNotifier.message).thenReturn('Server Failure');
    when(mockTvNotifier.tvSearchState).thenReturn(RequestState.Error);
    when(mockTvNotifier.searchResult).thenReturn(<Tv>[]);
    when(mockTvNotifier.message).thenReturn('Server Failure');

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));

    expect(find.text('Server Failure'), findsWidgets);
  });

  testWidgets('submitting query should trigger search on both notifiers',
      (WidgetTester tester) async {
    when(mockMovieNotifier.state).thenReturn(RequestState.Empty);
    when(mockMovieNotifier.searchResult).thenReturn(<Movie>[]);
    when(mockMovieNotifier.message).thenReturn('');
    when(mockTvNotifier.tvSearchState).thenReturn(RequestState.Empty);
    when(mockTvNotifier.searchResult).thenReturn(<Tv>[]);
    when(mockTvNotifier.message).thenReturn('');

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));

    await tester.enterText(find.byType(TextField), 'spiderman');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();

    verify(mockMovieNotifier.fetchMovieSearch('spiderman'));
    verify(mockTvNotifier.fetchSearchTvShow('spiderman'));
  });
}
