import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:equatable/equatable.dart';

class TvDetailState extends Equatable {
  final TvDetail? detail;
  final RequestState detailState;
  final String detailMessage;
  final List<Tv> recommendations;
  final RequestState recommendationState;
  final String recommendationMessage;
  final bool isAddedToWatchlist;
  final WatchlistActionStatus watchlistActionStatus;
  final String watchlistMessage;

  const TvDetailState({
    this.detail,
    this.detailState = RequestState.Empty,
    this.detailMessage = '',
    this.recommendations = const [],
    this.recommendationState = RequestState.Empty,
    this.recommendationMessage = '',
    this.isAddedToWatchlist = false,
    this.watchlistActionStatus = WatchlistActionStatus.None,
    this.watchlistMessage = '',
  });

  TvDetailState copyWith({
    TvDetail? detail,
    RequestState? detailState,
    String? detailMessage,
    List<Tv>? recommendations,
    RequestState? recommendationState,
    String? recommendationMessage,
    bool? isAddedToWatchlist,
    WatchlistActionStatus? watchlistActionStatus,
    String? watchlistMessage,
  }) {
    return TvDetailState(
      detail: detail ?? this.detail,
      detailState: detailState ?? this.detailState,
      detailMessage: detailMessage ?? this.detailMessage,
      recommendations: recommendations ?? this.recommendations,
      recommendationState: recommendationState ?? this.recommendationState,
      recommendationMessage: recommendationMessage ?? this.recommendationMessage,
      isAddedToWatchlist: isAddedToWatchlist ?? this.isAddedToWatchlist,
      watchlistActionStatus: watchlistActionStatus ?? this.watchlistActionStatus,
      watchlistMessage: watchlistMessage ?? this.watchlistMessage,
    );
  }

  @override
  List<Object?> get props => [
        detail,
        detailState,
        detailMessage,
        recommendations,
        recommendationState,
        recommendationMessage,
        isAddedToWatchlist,
        watchlistActionStatus,
        watchlistMessage,
      ];
}
