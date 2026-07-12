import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/presentation/bloc/movie_search/movie_search_cubit.dart';
import 'package:ditonton/presentation/bloc/movie_search/movie_search_state.dart';
import 'package:ditonton/presentation/bloc/tv_search/tv_search_cubit.dart';
import 'package:ditonton/presentation/bloc/tv_search/tv_search_state.dart';
import 'package:ditonton/presentation/pages/search_page.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:ditonton/presentation/widgets/tv_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';

class MockMovieSearchCubit extends MockCubit<MovieSearchState>
    implements MovieSearchCubit {}

class MockTvSearchCubit extends MockCubit<TvSearchState>
    implements TvSearchCubit {}

void main() {
  late MockMovieSearchCubit mockMovieCubit;
  late MockTvSearchCubit mockTvCubit;

  setUp(() {
    mockMovieCubit = MockMovieSearchCubit();
    mockTvCubit = MockTvSearchCubit();
    when(() => mockMovieCubit.fetchMovieSearch(any()))
        .thenAnswer((_) async {});
    when(() => mockTvCubit.fetchSearchTvShow(any())).thenAnswer((_) async {});
    when(() => mockMovieCubit.resetMovieSearch()).thenReturn(null);
    when(() => mockTvCubit.resetSearchTvShow()).thenReturn(null);
  });

  Widget _makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<MovieSearchCubit>.value(value: mockMovieCubit),
        BlocProvider<TvSearchCubit>.value(value: mockTvCubit),
      ],
      child: MaterialApp(home: body),
    );
  }

  testWidgets('Page should display a TextField and two tabs',
      (WidgetTester tester) async {
    when(() => mockMovieCubit.state).thenReturn(const MovieSearchState());
    when(() => mockTvCubit.state).thenReturn(const TvSearchState());

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));

    expect(find.byType(TextField), findsOneWidget);
    expect(find.byType(TabBar), findsOneWidget);
    expect(find.text('Movies'), findsOneWidget);
    expect(find.text('Tv Show'), findsOneWidget);
  });

  testWidgets('Page should display progress indicator when loading',
      (WidgetTester tester) async {
    when(() => mockMovieCubit.state)
        .thenReturn(const MovieSearchState(status: RequestState.Loading));
    when(() => mockTvCubit.state)
        .thenReturn(const TvSearchState(status: RequestState.Loading));

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));

    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });

  testWidgets('Movie tab should display results when data is loaded',
      (WidgetTester tester) async {
    when(() => mockMovieCubit.state).thenReturn(MovieSearchState(
      status: RequestState.Loaded,
      searchResult: testMovieList,
    ));
    when(() => mockTvCubit.state).thenReturn(TvSearchState(
      status: RequestState.Loaded,
      searchResult: testTvList,
    ));

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));
    await tester.pump();

    expect(find.byType(ListView), findsWidgets);
    expect(find.byType(MovieCard), findsOneWidget);
    expect(find.text(testMovie.title!), findsOneWidget);
  });

  testWidgets('Tv tab should display results when data is loaded',
      (WidgetTester tester) async {
    when(() => mockMovieCubit.state).thenReturn(MovieSearchState(
      status: RequestState.Loaded,
      searchResult: testMovieList,
    ));
    when(() => mockTvCubit.state).thenReturn(TvSearchState(
      status: RequestState.Loaded,
      searchResult: testTvList,
    ));

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));

    // Switch to the Tv Show tab.
    await tester.tap(find.text('Tv Show'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(TvCard), findsOneWidget);
    expect(find.text(testTv.name!), findsOneWidget);
  });

  testWidgets('Page should display error message when error',
      (WidgetTester tester) async {
    when(() => mockMovieCubit.state).thenReturn(const MovieSearchState(
      status: RequestState.Error,
      message: 'Server Failure',
    ));
    when(() => mockTvCubit.state).thenReturn(const TvSearchState(
      status: RequestState.Error,
      message: 'Server Failure',
    ));

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));

    expect(find.text('Server Failure'), findsWidgets);
  });

  testWidgets('submitting query should trigger search on both cubits',
      (WidgetTester tester) async {
    when(() => mockMovieCubit.state).thenReturn(const MovieSearchState());
    when(() => mockTvCubit.state).thenReturn(const TvSearchState());

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));

    await tester.enterText(find.byType(TextField), 'spiderman');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();

    verify(() => mockMovieCubit.fetchMovieSearch('spiderman')).called(1);
    verify(() => mockTvCubit.fetchSearchTvShow('spiderman')).called(1);
  });

  testWidgets(
      'Disposing the page should reset both cubits without throwing',
      (WidgetTester tester) async {
    when(() => mockMovieCubit.state).thenReturn(const MovieSearchState());
    when(() => mockTvCubit.state).thenReturn(const TvSearchState());

    await tester.pumpWidget(_makeTestableWidget(SearchPage()));

    await tester.enterText(find.byType(TextField), 'spiderman');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();

    // Clear the interactions recorded so far so the verification below can
    // only be satisfied by dispose's post-frame-callback reset calls.
    clearInteractions(mockMovieCubit);
    clearInteractions(mockTvCubit);

    // Replace the widget tree entirely, forcing SearchPage.dispose() to run.
    await tester.pumpWidget(
      _makeTestableWidget(const Scaffold(body: SizedBox())),
    );
    await tester.pump();

    // No exception should have been thrown by the post-frame-callback
    // calling reset methods after the widget (and its State) is disposed,
    // because the cubits are long-lived and provided at the app root.
    expect(tester.takeException(), isNull);

    verify(() => mockMovieCubit.resetMovieSearch()).called(1);
    verify(() => mockTvCubit.resetSearchTvShow()).called(1);
  });
}
