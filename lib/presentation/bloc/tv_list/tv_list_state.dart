import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:equatable/equatable.dart';

class TvListState extends Equatable {
  final RequestState nowPlayingState;
  final List<Tv> nowPlayingTvShow;
  final RequestState topRatedState;
  final List<Tv> topRatedTvShow;
  final RequestState popularState;
  final List<Tv> popularTvShow;
  final String message;

  const TvListState({
    this.nowPlayingState = RequestState.Empty,
    this.nowPlayingTvShow = const [],
    this.topRatedState = RequestState.Empty,
    this.topRatedTvShow = const [],
    this.popularState = RequestState.Empty,
    this.popularTvShow = const [],
    this.message = '',
  });

  TvListState copyWith({
    RequestState? nowPlayingState,
    List<Tv>? nowPlayingTvShow,
    RequestState? topRatedState,
    List<Tv>? topRatedTvShow,
    RequestState? popularState,
    List<Tv>? popularTvShow,
    String? message,
  }) {
    return TvListState(
      nowPlayingState: nowPlayingState ?? this.nowPlayingState,
      nowPlayingTvShow: nowPlayingTvShow ?? this.nowPlayingTvShow,
      topRatedState: topRatedState ?? this.topRatedState,
      topRatedTvShow: topRatedTvShow ?? this.topRatedTvShow,
      popularState: popularState ?? this.popularState,
      popularTvShow: popularTvShow ?? this.popularTvShow,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [
        nowPlayingState,
        nowPlayingTvShow,
        topRatedState,
        topRatedTvShow,
        popularState,
        popularTvShow,
        message,
      ];
}
