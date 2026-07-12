import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:equatable/equatable.dart';

class MovieDetailState extends Equatable {
  final MovieDetail? detail;
  final RequestState detailState;
  final String detailMessage;
  final List<Movie> recommendations;
  final RequestState recommendationState;
  final String recommendationMessage;
  final bool isAddedToWatchlist;
  final WatchlistActionStatus watchlistActionStatus;
  final String watchlistMessage;

  const MovieDetailState({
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

  MovieDetailState copyWith({
    MovieDetail? detail,
    RequestState? detailState,
    String? detailMessage,
    List<Movie>? recommendations,
    RequestState? recommendationState,
    String? recommendationMessage,
    bool? isAddedToWatchlist,
    WatchlistActionStatus? watchlistActionStatus,
    String? watchlistMessage,
  }) {
    return MovieDetailState(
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
