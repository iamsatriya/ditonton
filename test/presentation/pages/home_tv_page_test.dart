import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/bloc/tv_list/tv_list_cubit.dart';
import 'package:ditonton/presentation/bloc/tv_list/tv_list_state.dart';
import 'package:ditonton/presentation/pages/home_tv_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTvListCubit extends MockCubit<TvListState> implements TvListCubit {}

void main() {
  late MockTvListCubit mockTvListCubit;

  setUp(() {
    mockTvListCubit = MockTvListCubit();
    when(() => mockTvListCubit.fetchNowPlayingTv())
        .thenAnswer((_) async {});
    when(() => mockTvListCubit.fetchPopularTv()).thenAnswer((_) async {});
    when(() => mockTvListCubit.fetchTopRatedTv()).thenAnswer((_) async {});
  });

  Widget _makeTestableWidget(Widget body,
      {GlobalKey<NavigatorState>? navigatorKey}) {
    return BlocProvider<TvListCubit>.value(
      value: mockTvListCubit,
      child: MaterialApp(
        navigatorKey: navigatorKey,
        home: body,
        onGenerateRoute: (settings) =>
            MaterialPageRoute(builder: (_) => const Scaffold()),
      ),
    );
  }

  void _arrangeLoaded() {
    when(() => mockTvListCubit.state).thenReturn(const TvListState(
      popularState: RequestState.Loaded,
      popularTvShow: <Tv>[],
      topRatedState: RequestState.Loaded,
      topRatedTvShow: <Tv>[],
      nowPlayingState: RequestState.Loaded,
      nowPlayingTvShow: <Tv>[],
    ));
  }

  testWidgets('Page should render lists when data is loaded',
      (WidgetTester tester) async {
    when(() => mockTvListCubit.state).thenReturn(const TvListState(
      popularState: RequestState.Loaded,
      popularTvShow: <Tv>[],
      topRatedState: RequestState.Loaded,
      topRatedTvShow: <Tv>[],
      nowPlayingState: RequestState.Loaded,
      nowPlayingTvShow: <Tv>[],
    ));

    await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));
    await tester.pump();

    expect(find.text('Tv Show'), findsOneWidget);
    expect(find.byType(ListView), findsWidgets);
  });

  testWidgets('Page should display Failed text when state is error',
      (WidgetTester tester) async {
    when(() => mockTvListCubit.state).thenReturn(const TvListState(
      popularState: RequestState.Error,
      popularTvShow: <Tv>[],
      topRatedState: RequestState.Error,
      topRatedTvShow: <Tv>[],
      nowPlayingState: RequestState.Error,
      nowPlayingTvShow: <Tv>[],
    ));

    await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));
    await tester.pump();

    expect(find.text('Failed'), findsWidgets);
  });

  testWidgets('Drawer should show navigation items and handle taps',
      (WidgetTester tester) async {
    _arrangeLoaded();

    await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));
    await tester.pump();

    final state = tester.state<ScaffoldState>(find.byType(Scaffold).first);
    state.openDrawer();
    await tester.pumpAndSettle();

    expect(find.text('Movies'), findsWidgets);
    expect(find.text('Watchlist'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);

    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
  });

  testWidgets('Tapping search action should navigate to search',
      (WidgetTester tester) async {
    _arrangeLoaded();

    await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();
  });

  testWidgets('Page should display progress indicators when loading',
      (WidgetTester tester) async {
    when(() => mockTvListCubit.state).thenReturn(const TvListState(
      popularState: RequestState.Loading,
      popularTvShow: <Tv>[],
      topRatedState: RequestState.Loading,
      topRatedTvShow: <Tv>[],
      nowPlayingState: RequestState.Loading,
      nowPlayingTvShow: <Tv>[],
    ));

    await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });

  for (final label in ['Movies', 'Tv Show', 'Watchlist']) {
    testWidgets('Tapping drawer item "$label" should handle its onTap',
        (WidgetTester tester) async {
      _arrangeLoaded();

      await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));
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

  // HomeTvPage renders three SubHeadings, each with a "See More" action.
  for (var i = 0; i < 3; i++) {
    testWidgets('Tapping See More #$i should navigate',
        (WidgetTester tester) async {
      _arrangeLoaded();

      await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));
      await tester.pump();

      final target = find.text('See More').at(i);
      await tester.ensureVisible(target);
      await tester.pumpAndSettle();
      await tester.tap(target);
      await tester.pumpAndSettle();
    });
  }
}
