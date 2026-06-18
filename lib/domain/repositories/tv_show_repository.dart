import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/tv.dart';

abstract class TvShowRepository {
  Future<Either<Failure, List<Tv>>> getNowPlayingTvShow();
  Future<Either<Failure, List<Tv>>> getPopularTvShow();
  Future<Either<Failure, List<Tv>>> getTopRatedTvShow();
}
