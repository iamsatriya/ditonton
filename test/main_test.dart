import 'package:dartz/dartz.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/repositories/movie_repository.dart';
import 'package:ditonton/domain/repositories/tv_show_repository.dart';
import 'package:ditonton/injection.dart' as di;
import 'package:ditonton/injection.dart';
import 'package:ditonton/main.dart';
import 'package:ditonton/presentation/pages/about_page.dart';
import 'package:ditonton/presentation/pages/home_movie_page.dart';
import 'package:ditonton/presentation/pages/home_tv_page.dart';
import 'package:ditonton/presentation/pages/movie_detail_page.dart';
import 'package:ditonton/presentation/pages/now_playing_tv_page.dart';
import 'package:ditonton/presentation/pages/popular_movies_page.dart';
import 'package:ditonton/presentation/pages/popular_tv_page.dart';
import 'package:ditonton/presentation/pages/search_page.dart';
import 'package:ditonton/presentation/pages/top_rated_movies_page.dart';
import 'package:ditonton/presentation/pages/top_rated_tv_page.dart';
import 'package:ditonton/presentation/pages/tv_detail_page.dart';
import 'package:ditonton/presentation/pages/watchlist_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import 'helpers/test_helper.mocks.dart';

void main() {
  late MockMovieRepository mockMovieRepository;
  late MockTvShowRepository mockTvShowRepository;

  setUp(() async {
    await locator.reset();
    di.init();
    mockMovieRepository = MockMovieRepository();
    mockTvShowRepository = MockTvShowRepository();
    locator.allowReassignment = true;
    locator.registerLazySingleton<MovieRepository>(() => mockMovieRepository);
    locator
        .registerLazySingleton<TvShowRepository>(() => mockTvShowRepository);

    when(mockMovieRepository.getNowPlayingMovies())
        .thenAnswer((_) async => Right(<Movie>[]));
    when(mockMovieRepository.getPopularMovies())
        .thenAnswer((_) async => Right(<Movie>[]));
    when(mockMovieRepository.getTopRatedMovies())
        .thenAnswer((_) async => Right(<Movie>[]));
    when(mockTvShowRepository.getNowPlayingTvShow())
        .thenAnswer((_) async => Right(<Tv>[]));
    when(mockTvShowRepository.getPopularTvShow())
        .thenAnswer((_) async => Right(<Tv>[]));
    when(mockTvShowRepository.getTopRatedTvShow())
        .thenAnswer((_) async => Right(<Tv>[]));
  });

  testWidgets('MyApp should build a MaterialApp with HomeMoviePage as home',
      (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
    await tester.pump();

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(HomeMoviePage), findsOneWidget);
  });

  testWidgets('onGenerateRoute should resolve all named routes',
      (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
    await tester.pump();

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    final onGenerateRoute = materialApp.onGenerateRoute!;

    Route<dynamic>? routeFor(String? name, {Object? args}) =>
        onGenerateRoute(RouteSettings(name: name, arguments: args));

    expect(routeFor(HomeMoviePage.ROUTE_NAME), isA<Route>());
    expect(routeFor(PopularMoviesPage.ROUTE_NAME), isA<Route>());
    expect(routeFor(TopRatedMoviesPage.ROUTE_NAME), isA<Route>());
    expect(routeFor(MovieDetailPage.ROUTE_NAME, args: 1), isA<Route>());
    expect(routeFor(HomeTvPage.ROUTE_NAME), isA<Route>());
    expect(routeFor(NowPlayingTvPage.ROUTE_NAME), isA<Route>());
    expect(routeFor(PopularTvPage.ROUTE_NAME), isA<Route>());
    expect(routeFor(TopRatedTvPage.ROUTE_NAME), isA<Route>());
    expect(routeFor(TvDetailPage.ROUTE_NAME, args: 1), isA<Route>());
    expect(routeFor(SearchPage.ROUTE_NAME), isA<Route>());
    expect(routeFor(WatchlistPage.ROUTE_NAME), isA<Route>());
    expect(routeFor(AboutPage.ROUTE_NAME), isA<Route>());
    expect(routeFor('/unknown-route'), isA<Route>());
  });
}
