import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/common/utils.dart';
import 'package:ditonton/presentation/bloc/watchlist_movie/watchlist_movie_cubit.dart';
import 'package:ditonton/presentation/bloc/watchlist_movie/watchlist_movie_state.dart';
import 'package:ditonton/presentation/bloc/watchlist_tv/watchlist_tv_cubit.dart';
import 'package:ditonton/presentation/bloc/watchlist_tv/watchlist_tv_state.dart';
import 'package:ditonton/presentation/pages/watchlist_page.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';

class MockWatchlistMovieCubit extends MockCubit<WatchlistMovieState>
    implements WatchlistMovieCubit {}

class MockWatchlistTvCubit extends MockCubit<WatchlistTvState>
    implements WatchlistTvCubit {}

void main() {
  late MockWatchlistMovieCubit mockMovieCubit;
  late MockWatchlistTvCubit mockTvCubit;

  setUp(() {
    mockMovieCubit = MockWatchlistMovieCubit();
    mockTvCubit = MockWatchlistTvCubit();
    when(() => mockMovieCubit.fetchWatchlistMovies())
        .thenAnswer((_) async {});
    when(() => mockTvCubit.fetchWatchlistTvShow()).thenAnswer((_) async {});
  });

  Widget _makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<WatchlistMovieCubit>.value(value: mockMovieCubit),
        BlocProvider<WatchlistTvCubit>.value(value: mockTvCubit),
      ],
      child: MaterialApp(home: body),
    );
  }

  testWidgets('Page should display lists when data is loaded',
      (WidgetTester tester) async {
    when(() => mockMovieCubit.state).thenReturn(WatchlistMovieState(
      status: RequestState.Loaded,
      watchlistMovies: testMovieList,
    ));
    when(() => mockTvCubit.state).thenReturn(WatchlistTvState(
      status: RequestState.Loaded,
      watchlistTvShow: testTvList,
    ));

    await tester.pumpWidget(_makeTestableWidget(WatchlistPage()));
    await tester.pump();

    expect(find.byType(CustomScrollView), findsOneWidget);
    expect(find.byType(MovieCard), findsNWidgets(testMovieList.length));
    expect(find.byType(TvCard), findsNWidgets(testTvList.length));
    expect(find.text(testMovie.title!), findsOneWidget);
    expect(find.text(testTv.name!), findsOneWidget);
  });

  testWidgets('Page should display progress indicator when loading',
      (WidgetTester tester) async {
    when(() => mockMovieCubit.state)
        .thenReturn(const WatchlistMovieState(status: RequestState.Loading));
    when(() => mockTvCubit.state)
        .thenReturn(const WatchlistTvState(status: RequestState.Loading));

    await tester.pumpWidget(_makeTestableWidget(WatchlistPage()));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });

  testWidgets('Page should display error message when error',
      (WidgetTester tester) async {
    when(() => mockMovieCubit.state).thenReturn(const WatchlistMovieState(
      status: RequestState.Error,
      message: 'Movie Error',
    ));
    when(() => mockTvCubit.state).thenReturn(const WatchlistTvState(
      status: RequestState.Error,
      message: 'Tv Error',
    ));

    await tester.pumpWidget(_makeTestableWidget(WatchlistPage()));
    await tester.pump();

    expect(find.byKey(Key('error_message')), findsWidgets);
    expect(find.text('Movie Error'), findsOneWidget);
    expect(find.text('Tv Error'), findsOneWidget);
  });

  testWidgets(
      'Page should refetch watchlist movies and tv shows when navigated back to',
      (WidgetTester tester) async {
    when(() => mockMovieCubit.state).thenReturn(WatchlistMovieState(
      status: RequestState.Loaded,
      watchlistMovies: testMovieList,
    ));
    when(() => mockTvCubit.state).thenReturn(WatchlistTvState(
      status: RequestState.Loaded,
      watchlistTvShow: testTvList,
    ));

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<WatchlistMovieCubit>.value(value: mockMovieCubit),
          BlocProvider<WatchlistTvCubit>.value(value: mockTvCubit),
        ],
        child: MaterialApp(
          navigatorObservers: [routeObserver],
          home: WatchlistPage(),
        ),
      ),
    );
    await tester.pump();

    // Clear the interactions recorded from initState's initial fetch so the
    // verification below can only be satisfied by didPopNext's refetch.
    clearInteractions(mockMovieCubit);
    clearInteractions(mockTvCubit);

    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.push(MaterialPageRoute(builder: (_) => Scaffold()));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    navigator.pop();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    verify(() => mockMovieCubit.fetchWatchlistMovies()).called(1);
    verify(() => mockTvCubit.fetchWatchlistTvShow()).called(1);
  });
}
