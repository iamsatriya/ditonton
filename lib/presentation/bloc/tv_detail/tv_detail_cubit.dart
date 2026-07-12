import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/domain/usecases/get_tv_detail.dart';
import 'package:ditonton/domain/usecases/get_tv_recommendations.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status_tv.dart';
import 'package:ditonton/domain/usecases/remove_watchlist_tv.dart';
import 'package:ditonton/domain/usecases/save_watchlist_tv.dart';
import 'package:ditonton/presentation/bloc/tv_detail/tv_detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TvDetailCubit extends Cubit<TvDetailState> {
  final GetTvDetail getTvDetail;
  final GetTvRecommendations getTvRecommendations;
  final GetWatchListStatusTv getWatchListStatus;
  final SaveWatchlistTv saveWatchlist;
  final RemoveWatchlistTv removeWatchlist;

  TvDetailCubit({
    required this.getTvDetail,
    required this.getTvRecommendations,
    required this.getWatchListStatus,
    required this.saveWatchlist,
    required this.removeWatchlist,
  }) : super(const TvDetailState());

  Future<void> fetchTvDetail(int id) async {
    emit(state.copyWith(detailState: RequestState.Loading));

    final detailResult = await getTvDetail.execute(id);
    final recommendationResult = await getTvRecommendations.execute(id);

    detailResult.fold(
      (failure) {
        emit(state.copyWith(
          detailState: RequestState.Error,
          detailMessage: failure.message,
        ));
      },
      (tv) {
        emit(state.copyWith(
          detail: tv,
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
          (tvList) {
            emit(state.copyWith(
              detailState: RequestState.Loaded,
              recommendationState: RequestState.Loaded,
              recommendations: tvList,
            ));
          },
        );
      },
    );
  }

  Future<void> addWatchlist(TvDetail tv) {
    return _handleWatchlistAction(
      () => saveWatchlist.execute(tv),
      tv.id!,
    );
  }

  Future<void> removeFromWatchlist(TvDetail tv) {
    return _handleWatchlistAction(
      () => removeWatchlist.execute(tv),
      tv.id!,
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
    int tvId,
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

    await loadWatchlistStatus(tvId);

    emit(state.copyWith(watchlistActionStatus: WatchlistActionStatus.None));
  }

  Future<void> loadWatchlistStatus(int id) async {
    final result = await getWatchListStatus.execute(id);
    emit(state.copyWith(isAddedToWatchlist: result));
  }
}
