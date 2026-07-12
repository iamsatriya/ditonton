import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/presentation/bloc/movie_detail/movie_detail_cubit.dart';
import 'package:ditonton/presentation/bloc/movie_detail/movie_detail_state.dart';
import 'package:ditonton/presentation/pages/movie_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';

class MockMovieDetailCubit extends MockCubit<MovieDetailState>
    implements MovieDetailCubit {}

void main() {
  late MockMovieDetailCubit mockCubit;

  setUpAll(() {
    registerFallbackValue(testMovieDetail);
  });

  setUp(() {
    mockCubit = MockMovieDetailCubit();
    when(() => mockCubit.fetchMovieDetail(any())).thenAnswer((_) async {});
    when(() => mockCubit.loadWatchlistStatus(any())).thenAnswer((_) async {});
    when(() => mockCubit.addWatchlist(any())).thenAnswer((_) async {});
    when(() => mockCubit.removeFromWatchlist(any()))
        .thenAnswer((_) async {});
  });

  Widget _makeTestableWidget(Widget body) {
    return BlocProvider<MovieDetailCubit>.value(
      value: mockCubit,
      child: MaterialApp(
        home: body,
        onGenerateRoute: (settings) =>
            MaterialPageRoute(builder: (_) => const Scaffold()),
      ),
    );
  }

  final loadedState = MovieDetailState(
    detailState: RequestState.Loaded,
    detail: testMovieDetail,
    recommendationState: RequestState.Loaded,
    recommendations: <Movie>[],
    isAddedToWatchlist: false,
  );

  testWidgets(
      'Watchlist button should display add icon when movie not added to watchlist',
      (WidgetTester tester) async {
    when(() => mockCubit.state).thenReturn(loadedState);

    final watchlistButtonIcon = find.byIcon(Icons.add);

    await tester.pumpWidget(_makeTestableWidget(MovieDetailPage(id: 1)));

    expect(watchlistButtonIcon, findsOneWidget);
  });

  testWidgets(
      'Watchlist button should dispay check icon when movie is added to wathclist',
      (WidgetTester tester) async {
    when(() => mockCubit.state)
        .thenReturn(loadedState.copyWith(isAddedToWatchlist: true));

    final watchlistButtonIcon = find.byIcon(Icons.check);

    await tester.pumpWidget(_makeTestableWidget(MovieDetailPage(id: 1)));

    expect(watchlistButtonIcon, findsOneWidget);
  });

  testWidgets(
      'Watchlist button should display Snackbar when added to watchlist',
      (WidgetTester tester) async {
    final stateBefore = loadedState;
    final stateAfter = loadedState.copyWith(
      watchlistActionStatus: WatchlistActionStatus.Success,
      watchlistMessage: 'Added to Watchlist',
    );

    whenListen(
      mockCubit,
      Stream.fromIterable([stateAfter]),
      initialState: stateBefore,
    );

    final watchlistButton = find.byType(FilledButton);

    await tester.pumpWidget(_makeTestableWidget(MovieDetailPage(id: 1)));

    expect(find.byIcon(Icons.add), findsOneWidget);

    await tester.tap(watchlistButton);
    await tester.pump();

    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Added to Watchlist'), findsOneWidget);
  });

  testWidgets(
      'Watchlist button should display an AlertDialog again on a second '
      'consecutive failure outcome, not just the first (regression guard: '
      'watchlistActionStatus must reset to None between actions so '
      "listenWhen's previous != current check fires again)",
      (WidgetTester tester) async {
    final stateFailure1 = loadedState.copyWith(
      watchlistActionStatus: WatchlistActionStatus.Failure,
      watchlistMessage: 'First failure',
    );
    final stateResetToNone = loadedState.copyWith(
      watchlistActionStatus: WatchlistActionStatus.None,
      watchlistMessage: 'First failure',
    );
    final stateFailure2 = loadedState.copyWith(
      watchlistActionStatus: WatchlistActionStatus.Failure,
      watchlistMessage: 'Second failure',
    );

    whenListen(
      mockCubit,
      Stream.fromIterable([stateFailure1, stateResetToNone, stateFailure2]),
      initialState: loadedState,
    );

    await tester.pumpWidget(_makeTestableWidget(MovieDetailPage(id: 1)));

    await tester.tap(find.byType(FilledButton));
    await tester.pump();

    // First transition (None -> Failure) shows its AlertDialog.
    expect(find.text('First failure'), findsOneWidget);

    // Let the stream finish emitting the reset-to-None and second Failure
    // states. Unlike a SnackBar, an AlertDialog has no display-duration
    // timer to advance, so plain pumps are enough to flush the remaining
    // stream events. If watchlistActionStatus never reset to None in
    // between, this second Failure would be indistinguishable from the
    // first to `listenWhen` and no second AlertDialog would ever show.
    for (var i = 0; i < 5; i++) {
      await tester.pump();
    }

    expect(find.text('Second failure'), findsOneWidget);
  });

  testWidgets(
      'Watchlist button should display AlertDialog when add to watchlist failed',
      (WidgetTester tester) async {
    final stateBefore = loadedState;
    final stateAfter = loadedState.copyWith(
      watchlistActionStatus: WatchlistActionStatus.Failure,
      watchlistMessage: 'Failed',
    );

    whenListen(
      mockCubit,
      Stream.fromIterable([stateAfter]),
      initialState: stateBefore,
    );

    final watchlistButton = find.byType(FilledButton);

    await tester.pumpWidget(_makeTestableWidget(MovieDetailPage(id: 1)));

    expect(find.byIcon(Icons.add), findsOneWidget);

    await tester.tap(watchlistButton);
    await tester.pump();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Failed'), findsOneWidget);
  });

  testWidgets('Page should display progress bar when movie is loading',
      (WidgetTester tester) async {
    when(() => mockCubit.state)
        .thenReturn(const MovieDetailState(detailState: RequestState.Loading));

    await tester.pumpWidget(_makeTestableWidget(MovieDetailPage(id: 1)));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Page should display error text when movie state is error',
      (WidgetTester tester) async {
    when(() => mockCubit.state).thenReturn(const MovieDetailState(
      detailState: RequestState.Error,
      detailMessage: 'Error message',
    ));

    await tester.pumpWidget(_makeTestableWidget(MovieDetailPage(id: 1)));

    expect(find.text('Error message'), findsOneWidget);
  });

  testWidgets('Recommendations should show progress bar when loading',
      (WidgetTester tester) async {
    when(() => mockCubit.state).thenReturn(loadedState.copyWith(
      recommendationState: RequestState.Loading,
    ));

    await tester.pumpWidget(_makeTestableWidget(MovieDetailPage(id: 1)));

    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });

  testWidgets('Recommendations should show error text when error',
      (WidgetTester tester) async {
    when(() => mockCubit.state).thenReturn(loadedState.copyWith(
      recommendationState: RequestState.Error,
      recommendationMessage: 'Recommendation error',
    ));

    await tester.pumpWidget(_makeTestableWidget(MovieDetailPage(id: 1)));

    expect(find.text('Recommendation error'), findsOneWidget);
  });

  testWidgets('Recommendations should show a horizontal list when loaded',
      (WidgetTester tester) async {
    when(() => mockCubit.state).thenReturn(loadedState.copyWith(
      recommendations: testMovieList,
    ));

    await tester.pumpWidget(_makeTestableWidget(MovieDetailPage(id: 1)));

    expect(find.byType(ListView), findsWidgets);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pump();
  });
}
