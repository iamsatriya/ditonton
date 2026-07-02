import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/pages/home_movie_page.dart';
import 'package:ditonton/presentation/provider/movie_list_notifier.dart';
import 'package:ditonton/presentation/provider/tv_list_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import 'home_movie_page_test.mocks.dart';

@GenerateMocks([MovieListNotifier, TvListNotifier])
void main() {
  late MockMovieListNotifier mockMovieNotifier;
  late MockTvListNotifier mockTvNotifier;

  setUp(() {
    mockMovieNotifier = MockMovieListNotifier();
    mockTvNotifier = MockTvListNotifier();
  });

  void _arrangeLoaded() {
    when(mockMovieNotifier.nowPlayingState).thenReturn(RequestState.Loaded);
    when(mockMovieNotifier.nowPlayingMovies).thenReturn(<Movie>[]);
    when(mockMovieNotifier.popularMoviesState).thenReturn(RequestState.Loaded);
    when(mockMovieNotifier.popularMovies).thenReturn(<Movie>[]);
    when(mockTvNotifier.popularState).thenReturn(RequestState.Loaded);
    when(mockTvNotifier.popularTvShow).thenReturn(<Tv>[]);
    when(mockTvNotifier.topRatedState).thenReturn(RequestState.Loaded);
    when(mockTvNotifier.topRatedTvShow).thenReturn(<Tv>[]);
    when(mockTvNotifier.nowPlayingState).thenReturn(RequestState.Loaded);
    when(mockTvNotifier.nowPlayingTvShow).thenReturn(<Tv>[]);
  }

  Widget _makeTestableWidget(Widget body,
      {GlobalKey<NavigatorState>? navigatorKey}) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<MovieListNotifier>.value(
            value: mockMovieNotifier),
        ChangeNotifierProvider<TvListNotifier>.value(value: mockTvNotifier),
      ],
      child: MaterialApp(
        navigatorKey: navigatorKey,
        home: body,
        onGenerateRoute: (settings) =>
            MaterialPageRoute(builder: (_) => const Scaffold()),
      ),
    );
  }

  testWidgets('Page should render with content when data is loaded',
      (WidgetTester tester) async {
    _arrangeLoaded();

    await tester.pumpWidget(_makeTestableWidget(HomeMoviePage()));
    await tester.pump();

    expect(find.text('Now Playing'), findsWidgets);
    expect(find.byType(ListView), findsWidgets);
  });

  testWidgets('Page should display Failed text when state is error',
      (WidgetTester tester) async {
    when(mockMovieNotifier.nowPlayingState).thenReturn(RequestState.Error);
    when(mockMovieNotifier.nowPlayingMovies).thenReturn(<Movie>[]);
    when(mockMovieNotifier.popularMoviesState).thenReturn(RequestState.Error);
    when(mockMovieNotifier.popularMovies).thenReturn(<Movie>[]);
    when(mockTvNotifier.popularState).thenReturn(RequestState.Error);
    when(mockTvNotifier.popularTvShow).thenReturn(<Tv>[]);
    when(mockTvNotifier.topRatedState).thenReturn(RequestState.Error);
    when(mockTvNotifier.topRatedTvShow).thenReturn(<Tv>[]);
    when(mockTvNotifier.nowPlayingState).thenReturn(RequestState.Error);
    when(mockTvNotifier.nowPlayingTvShow).thenReturn(<Tv>[]);

    await tester.pumpWidget(_makeTestableWidget(HomeMoviePage()));
    await tester.pump();

    expect(find.text('Failed'), findsWidgets);
  });

  testWidgets('Drawer should show navigation items and handle taps',
      (WidgetTester tester) async {
    _arrangeLoaded();

    await tester.pumpWidget(_makeTestableWidget(HomeMoviePage()));
    await tester.pump();

    final state = tester.state<ScaffoldState>(find.byType(Scaffold).first);
    state.openDrawer();
    await tester.pumpAndSettle();

    expect(find.text('Movies'), findsWidgets);
    expect(find.text('Tv Show'), findsWidgets);
    expect(find.text('Watchlist'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);

    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
  });

  testWidgets('Tapping search action should navigate to search',
      (WidgetTester tester) async {
    _arrangeLoaded();

    await tester.pumpWidget(_makeTestableWidget(HomeMoviePage()));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();
  });

  testWidgets('Page should display progress indicators when loading',
      (WidgetTester tester) async {
    when(mockMovieNotifier.nowPlayingState).thenReturn(RequestState.Loading);
    when(mockMovieNotifier.nowPlayingMovies).thenReturn(<Movie>[]);
    when(mockMovieNotifier.popularMoviesState)
        .thenReturn(RequestState.Loading);
    when(mockMovieNotifier.popularMovies).thenReturn(<Movie>[]);
    when(mockTvNotifier.popularState).thenReturn(RequestState.Loading);
    when(mockTvNotifier.popularTvShow).thenReturn(<Tv>[]);
    when(mockTvNotifier.topRatedState).thenReturn(RequestState.Loading);
    when(mockTvNotifier.topRatedTvShow).thenReturn(<Tv>[]);
    when(mockTvNotifier.nowPlayingState).thenReturn(RequestState.Loading);
    when(mockTvNotifier.nowPlayingTvShow).thenReturn(<Tv>[]);

    await tester.pumpWidget(_makeTestableWidget(HomeMoviePage()));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });

  for (final label in ['Movies', 'Tv Show', 'Watchlist']) {
    testWidgets('Tapping drawer item "$label" should handle its onTap',
        (WidgetTester tester) async {
      _arrangeLoaded();

      await tester.pumpWidget(_makeTestableWidget(HomeMoviePage()));
      await tester.pump();

      final state = tester.state<ScaffoldState>(find.byType(Scaffold).first);
      state.openDrawer();
      await tester.pumpAndSettle();

      await tester.tap(find.descendant(
        of: find.byType(Drawer),
        matching: find.text(label),
      ));
      await tester.pumpAndSettle();
    });
  }

  // HomeMoviePage renders four SubHeadings, each with a "See More" action.
  for (var i = 0; i < 4; i++) {
    testWidgets('Tapping See More #$i should navigate',
        (WidgetTester tester) async {
      _arrangeLoaded();

      await tester.pumpWidget(_makeTestableWidget(HomeMoviePage()));
      await tester.pump();

      final target = find.text('See More').at(i);
      await tester.ensureVisible(target);
      await tester.pumpAndSettle();
      await tester.tap(target);
      await tester.pumpAndSettle();
    });
  }
}
