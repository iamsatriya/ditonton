import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/pages/home_tv_page.dart';
import 'package:ditonton/presentation/provider/tv_list_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import 'home_tv_page_test.mocks.dart';

@GenerateMocks([TvListNotifier])
void main() {
  late MockTvListNotifier mockTvNotifier;

  setUp(() {
    mockTvNotifier = MockTvListNotifier();
  });

  Widget _makeTestableWidget(Widget body) {
    return ChangeNotifierProvider<TvListNotifier>.value(
      value: mockTvNotifier,
      child: MaterialApp(
        home: body,
        onGenerateRoute: (settings) =>
            MaterialPageRoute(builder: (_) => const Scaffold()),
      ),
    );
  }

  void _arrangeLoaded() {
    when(mockTvNotifier.popularState).thenReturn(RequestState.Loaded);
    when(mockTvNotifier.popularTvShow).thenReturn(<Tv>[]);
    when(mockTvNotifier.topRatedState).thenReturn(RequestState.Loaded);
    when(mockTvNotifier.topRatedTvShow).thenReturn(<Tv>[]);
    when(mockTvNotifier.nowPlayingState).thenReturn(RequestState.Loaded);
    when(mockTvNotifier.nowPlayingTvShow).thenReturn(<Tv>[]);
  }

  testWidgets('Page should render lists when data is loaded',
      (WidgetTester tester) async {
    when(mockTvNotifier.popularState).thenReturn(RequestState.Loaded);
    when(mockTvNotifier.popularTvShow).thenReturn(<Tv>[]);
    when(mockTvNotifier.topRatedState).thenReturn(RequestState.Loaded);
    when(mockTvNotifier.topRatedTvShow).thenReturn(<Tv>[]);
    when(mockTvNotifier.nowPlayingState).thenReturn(RequestState.Loaded);
    when(mockTvNotifier.nowPlayingTvShow).thenReturn(<Tv>[]);

    await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));
    await tester.pump();

    expect(find.text('Tv Show'), findsOneWidget);
    expect(find.byType(ListView), findsWidgets);
  });

  testWidgets('Page should display Failed text when state is error',
      (WidgetTester tester) async {
    when(mockTvNotifier.popularState).thenReturn(RequestState.Error);
    when(mockTvNotifier.popularTvShow).thenReturn(<Tv>[]);
    when(mockTvNotifier.topRatedState).thenReturn(RequestState.Error);
    when(mockTvNotifier.topRatedTvShow).thenReturn(<Tv>[]);
    when(mockTvNotifier.nowPlayingState).thenReturn(RequestState.Error);
    when(mockTvNotifier.nowPlayingTvShow).thenReturn(<Tv>[]);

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

  testWidgets('Tapping See More should navigate',
      (WidgetTester tester) async {
    _arrangeLoaded();

    await tester.pumpWidget(_makeTestableWidget(HomeTvPage()));
    await tester.pump();

    await tester.tap(find.text('See More').first);
    await tester.pumpAndSettle();
  });
}
