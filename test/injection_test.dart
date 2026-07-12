import 'package:ditonton/injection.dart' as di;
import 'package:ditonton/injection.dart';
import 'package:ditonton/presentation/bloc/movie_detail/movie_detail_cubit.dart';
import 'package:ditonton/presentation/bloc/movie_list/movie_list_cubit.dart';
import 'package:ditonton/presentation/bloc/movie_search/movie_search_cubit.dart';
import 'package:ditonton/presentation/bloc/now_playing_tv/now_playing_tv_cubit.dart';
import 'package:ditonton/presentation/bloc/popular_movies/popular_movies_cubit.dart';
import 'package:ditonton/presentation/bloc/popular_tv/popular_tv_cubit.dart';
import 'package:ditonton/presentation/bloc/top_rated_movies/top_rated_movies_cubit.dart';
import 'package:ditonton/presentation/bloc/top_rated_tv/top_rated_tv_cubit.dart';
import 'package:ditonton/presentation/bloc/tv_detail/tv_detail_cubit.dart';
import 'package:ditonton/presentation/bloc/tv_list/tv_list_cubit.dart';
import 'package:ditonton/presentation/bloc/tv_search/tv_search_cubit.dart';
import 'package:ditonton/presentation/bloc/watchlist_movie/watchlist_movie_cubit.dart';
import 'package:ditonton/presentation/bloc/watchlist_tv/watchlist_tv_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await locator.reset();
    await di.init();
  });

  test('should register and resolve all movie providers', () {
    expect(locator<MovieDetailCubit>(), isA<MovieDetailCubit>());
    expect(locator<MovieSearchCubit>(), isA<MovieSearchCubit>());
    expect(locator<MovieListCubit>(), isA<MovieListCubit>());
    expect(locator<PopularMoviesCubit>(), isA<PopularMoviesCubit>());
    expect(locator<TopRatedMoviesCubit>(), isA<TopRatedMoviesCubit>());
    expect(locator<WatchlistMovieCubit>(), isA<WatchlistMovieCubit>());
  });

  test('should register and resolve all tv providers', () {
    expect(locator<TvListCubit>(), isA<TvListCubit>());
    expect(locator<PopularTvCubit>(), isA<PopularTvCubit>());
    expect(locator<TopRatedTvCubit>(), isA<TopRatedTvCubit>());
    expect(locator<NowPlayingTvCubit>(), isA<NowPlayingTvCubit>());
    expect(locator<TvDetailCubit>(), isA<TvDetailCubit>());
    expect(locator<TvSearchCubit>(), isA<TvSearchCubit>());
    expect(locator<WatchlistTvCubit>(), isA<WatchlistTvCubit>());
  });
}
