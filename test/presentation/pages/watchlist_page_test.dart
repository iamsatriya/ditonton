import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/pages/watchlist_page.dart';
import 'package:ditonton/presentation/provider/watchlist_movie_notifier.dart';
import 'package:ditonton/presentation/provider/watchlist_tv_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../../dummy_data/dummy_objects.dart';
import 'watchlist_page_test.mocks.dart';

@GenerateMocks([WatchlistMovieNotifier, WatchlistTvNotifier])
void main() {
  late MockWatchlistMovieNotifier mockMovieNotifier;
  late MockWatchlistTvNotifier mockTvNotifier;

  setUp(() {
    mockMovieNotifier = MockWatchlistMovieNotifier();
    mockTvNotifier = MockWatchlistTvNotifier();
  });

  Widget _makeTestableWidget(Widget body) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<WatchlistMovieNotifier>.value(
            value: mockMovieNotifier),
        ChangeNotifierProvider<WatchlistTvNotifier>.value(
            value: mockTvNotifier),
      ],
      child: MaterialApp(home: body),
    );
  }

  testWidgets('Page should display lists when data is loaded',
      (WidgetTester tester) async {
    when(mockMovieNotifier.watchlistState).thenReturn(RequestState.Loaded);
    when(mockMovieNotifier.watchlistMovies).thenReturn(<Movie>[testWatchlistMovie]);
    when(mockMovieNotifier.message).thenReturn('');
    when(mockTvNotifier.watchlistState).thenReturn(RequestState.Loaded);
    when(mockTvNotifier.watchlistTvShow).thenReturn(<Tv>[testWatchlistTv]);
    when(mockTvNotifier.message).thenReturn('');

    await tester.pumpWidget(_makeTestableWidget(WatchlistPage()));
    await tester.pump();

    expect(find.byType(CustomScrollView), findsOneWidget);
  });

  testWidgets('Page should display progress indicator when loading',
      (WidgetTester tester) async {
    when(mockMovieNotifier.watchlistState).thenReturn(RequestState.Loading);
    when(mockMovieNotifier.watchlistMovies).thenReturn(<Movie>[]);
    when(mockMovieNotifier.message).thenReturn('');
    when(mockTvNotifier.watchlistState).thenReturn(RequestState.Loading);
    when(mockTvNotifier.watchlistTvShow).thenReturn(<Tv>[]);
    when(mockTvNotifier.message).thenReturn('');

    await tester.pumpWidget(_makeTestableWidget(WatchlistPage()));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });

  testWidgets('Page should display error message when error',
      (WidgetTester tester) async {
    when(mockMovieNotifier.watchlistState).thenReturn(RequestState.Error);
    when(mockMovieNotifier.watchlistMovies).thenReturn(<Movie>[]);
    when(mockMovieNotifier.message).thenReturn('Movie Error');
    when(mockTvNotifier.watchlistState).thenReturn(RequestState.Error);
    when(mockTvNotifier.watchlistTvShow).thenReturn(<Tv>[]);
    when(mockTvNotifier.message).thenReturn('Tv Error');

    await tester.pumpWidget(_makeTestableWidget(WatchlistPage()));
    await tester.pump();

    expect(find.byKey(Key('error_message')), findsWidgets);
    expect(find.text('Movie Error'), findsOneWidget);
    expect(find.text('Tv Error'), findsOneWidget);
  });
}
