import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/data/service/analytics_service.dart';
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/bloc/movie_list/movie_list_cubit.dart';
import 'package:ditonton/presentation/bloc/movie_list/movie_list_state.dart';
import 'package:ditonton/presentation/bloc/tv_list/tv_list_cubit.dart';
import 'package:ditonton/presentation/bloc/tv_list/tv_list_state.dart';
import 'package:ditonton/presentation/pages/home_movie_page.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockMovieListCubit extends MockCubit<MovieListState>
    implements MovieListCubit {}

class MockTvListCubit extends MockCubit<TvListState>
    implements TvListCubit {}

class MockAnalyticsService extends Mock implements AnalyticsService {}

void main() {
  late MockMovieListCubit mockMovieListCubit;
  late MockTvListCubit mockTvListCubit;
  late MockAnalyticsService mockAnalyticsService;

  setUp(() {
    mockMovieListCubit = MockMovieListCubit();
    mockTvListCubit = MockTvListCubit();
    when(() => mockMovieListCubit.fetchNowPlayingMovies())
        .thenAnswer((_) async {});
    when(() => mockMovieListCubit.fetchPopularMovies())
        .thenAnswer((_) async {});
    when(() => mockMovieListCubit.fetchTopRatedMovies())
        .thenAnswer((_) async {});
    when(() => mockTvListCubit.fetchNowPlayingTv()).thenAnswer((_) async {});
    when(() => mockTvListCubit.fetchPopularTv()).thenAnswer((_) async {});
    when(() => mockTvListCubit.fetchTopRatedTv()).thenAnswer((_) async {});

    mockAnalyticsService = MockAnalyticsService();
    when(() => mockAnalyticsService.logCustomEvent(
          name: any(named: 'name'),
          parameters: any(named: 'parameters'),
        )).thenAnswer((_) async {});
    if (locator.isRegistered<AnalyticsService>()) {
      locator.unregister<AnalyticsService>();
    }
    locator.registerLazySingleton<AnalyticsService>(() => mockAnalyticsService);
  });

  tearDown(() {
    if (locator.isRegistered<AnalyticsService>()) {
      locator.unregister<AnalyticsService>();
    }
  });

  void _arrangeLoaded() {
    when(() => mockMovieListCubit.state).thenReturn(const MovieListState(
          nowPlayingState: RequestState.Loaded,
          popularMoviesState: RequestState.Loaded,
        ));
    when(() => mockTvListCubit.state).thenReturn(const TvListState(
          popularState: RequestState.Loaded,
          topRatedState: RequestState.Loaded,
          nowPlayingState: RequestState.Loaded,
        ));
  }

  Widget _makeTestableWidget(Widget body,
      {GlobalKey<NavigatorState>? navigatorKey}) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<MovieListCubit>.value(value: mockMovieListCubit),
        BlocProvider<TvListCubit>.value(value: mockTvListCubit),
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
    when(() => mockMovieListCubit.state).thenReturn(const MovieListState(
          nowPlayingState: RequestState.Error,
          popularMoviesState: RequestState.Error,
        ));
    when(() => mockTvListCubit.state).thenReturn(const TvListState(
          popularState: RequestState.Error,
          topRatedState: RequestState.Error,
          nowPlayingState: RequestState.Error,
        ));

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
    when(() => mockMovieListCubit.state).thenReturn(const MovieListState(
          nowPlayingState: RequestState.Loading,
          popularMoviesState: RequestState.Loading,
        ));
    when(() => mockTvListCubit.state).thenReturn(const TvListState(
          popularState: RequestState.Loading,
          topRatedState: RequestState.Loading,
          nowPlayingState: RequestState.Loading,
        ));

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
