import 'package:ditonton/injection.dart' as di;
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/provider/movie_detail_notifier.dart';
import 'package:ditonton/presentation/provider/movie_list_notifier.dart';
import 'package:ditonton/presentation/provider/movie_search_notifier.dart';
import 'package:ditonton/presentation/provider/now_playing_tv_notifier.dart';
import 'package:ditonton/presentation/provider/popular_movies_notifier.dart';
import 'package:ditonton/presentation/provider/popular_tv_notifier.dart';
import 'package:ditonton/presentation/provider/top_rated_movies_notifier.dart';
import 'package:ditonton/presentation/provider/top_rated_tv_notifier.dart';
import 'package:ditonton/presentation/provider/tv_detail_notifier.dart';
import 'package:ditonton/presentation/provider/tv_list_notifier.dart';
import 'package:ditonton/presentation/provider/tv_search_notifier.dart';
import 'package:ditonton/presentation/provider/watchlist_movie_notifier.dart';
import 'package:ditonton/presentation/provider/watchlist_tv_notifier.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await locator.reset();
    await di.init();
  });

  test('should register and resolve all movie providers', () {
    expect(locator<MovieListNotifier>(), isA<MovieListNotifier>());
    expect(locator<MovieDetailNotifier>(), isA<MovieDetailNotifier>());
    expect(locator<MovieSearchNotifier>(), isA<MovieSearchNotifier>());
    expect(locator<PopularMoviesNotifier>(), isA<PopularMoviesNotifier>());
    expect(locator<TopRatedMoviesNotifier>(), isA<TopRatedMoviesNotifier>());
    expect(locator<WatchlistMovieNotifier>(), isA<WatchlistMovieNotifier>());
  });

  test('should register and resolve all tv providers', () {
    expect(locator<TvListNotifier>(), isA<TvListNotifier>());
    expect(locator<PopularTvNotifier>(), isA<PopularTvNotifier>());
    expect(locator<TopRatedTvNotifier>(), isA<TopRatedTvNotifier>());
    expect(locator<NowPlayingTvNotifier>(), isA<NowPlayingTvNotifier>());
    expect(locator<TvDetailNotifier>(), isA<TvDetailNotifier>());
    expect(locator<TvSearchNotifier>(), isA<TvSearchNotifier>());
    expect(locator<WatchlistTvNotifier>(), isA<WatchlistTvNotifier>());
  });
}
