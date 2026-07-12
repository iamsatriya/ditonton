import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/domain/usecases/get_movie_detail.dart';
import 'package:ditonton/domain/usecases/get_movie_recommendations.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist.dart';
import 'package:ditonton/domain/usecases/save_watchlist.dart';
import 'package:ditonton/presentation/bloc/movie_detail/movie_detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MovieDetailCubit extends Cubit<MovieDetailState> {
  final GetMovieDetail getMovieDetail;
  final GetMovieRecommendations getMovieRecommendations;
  final GetWatchListStatus getWatchListStatus;
  final SaveWatchlist saveWatchlist;
  final RemoveWatchlist removeWatchlist;

  MovieDetailCubit({
    required this.getMovieDetail,
    required this.getMovieRecommendations,
    required this.getWatchListStatus,
    required this.saveWatchlist,
    required this.removeWatchlist,
  }) : super(const MovieDetailState());

  Future<void> fetchMovieDetail(int id) async {
    emit(state.copyWith(detailState: RequestState.Loading));

    final detailResult = await getMovieDetail.execute(id);
    final recommendationResult = await getMovieRecommendations.execute(id);

    detailResult.fold(
      (failure) {
        emit(state.copyWith(
          detailState: RequestState.Error,
          detailMessage: failure.message,
        ));
      },
      (movie) {
        emit(state.copyWith(
          detail: movie,
          recommendationState: RequestState.Loading,
        ));

        recommendationResult.fold(
          (failure) {
            emit(state.copyWith(
              detailState: RequestState.Loaded,
              recommendationState: RequestState.Error,
              recommendationMessage: failure.message,
            ));
          },
          (movies) {
            emit(state.copyWith(
              detailState: RequestState.Loaded,
              recommendationState: RequestState.Loaded,
              recommendations: movies,
            ));
          },
        );
      },
    );
  }

  Future<void> addWatchlist(MovieDetail movie) {
    return _handleWatchlistAction(
      () => saveWatchlist.execute(movie),
      movie.id,
    );
  }

  Future<void> removeFromWatchlist(MovieDetail movie) {
    return _handleWatchlistAction(
      () => removeWatchlist.execute(movie),
      movie.id,
    );
  }

  /// Shared choreography for `addWatchlist`/`removeFromWatchlist`: fold the
  /// action's result into `watchlistActionStatus`/`watchlistMessage`, refresh
  /// `isAddedToWatchlist` via `loadWatchlistStatus`, then reset
  /// `watchlistActionStatus` back to `None` so the enum acts as a one-shot
  /// "pulse". Without that reset, two consecutive actions with the same
  /// outcome (e.g. success -> success) would never satisfy the page's
  /// `listenWhen: previous.watchlistActionStatus != current.watchlistActionStatus`
  /// and the SnackBar/AlertDialog would silently fail to show the second time.
  Future<void> _handleWatchlistAction(
    Future<Either<Failure, String>> Function() action,
    int movieId,
  ) async {
    final result = await action();

    result.fold(
      (failure) {
        emit(state.copyWith(
          watchlistActionStatus: WatchlistActionStatus.Failure,
          watchlistMessage: failure.message,
        ));
      },
      (successMessage) {
        emit(state.copyWith(
          watchlistActionStatus: WatchlistActionStatus.Success,
          watchlistMessage: successMessage,
        ));
      },
    );

    await loadWatchlistStatus(movieId);

    emit(state.copyWith(watchlistActionStatus: WatchlistActionStatus.None));
  }

  Future<void> loadWatchlistStatus(int id) async {
    final result = await getWatchListStatus.execute(id);
    emit(state.copyWith(isAddedToWatchlist: result));
  }
}
