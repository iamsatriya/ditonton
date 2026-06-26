import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';

abstract class TvShowRepository {
  Future<Either<Failure, List<Tv>>> getNowPlayingTvShow();
  Future<Either<Failure, List<Tv>>> getPopularTvShow();
  Future<Either<Failure, List<Tv>>> getTopRatedTvShow();
  Future<Either<Failure, TvDetail>> getDetailTvShow(int id);
  Future<Either<Failure, List<Tv>>> getRecommendationTvShow(int id);
  Future<Either<Failure, List<Tv>>> searchTvShow(String query);
  Future<Either<Failure, String>> saveWatchlist(TvDetail tv);
  Future<Either<Failure, String>> removeWatchlist(TvDetail tv);
  Future<bool> isAddedToWatchlist(int id);
  Future<Either<Failure, List<Tv>>> getWatchlistTvShow();
}
