import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:equatable/equatable.dart';

class WatchlistTvState extends Equatable {
  final RequestState status;
  final List<Tv> watchlistTvShow;
  final String message;

  const WatchlistTvState({
    this.status = RequestState.Empty,
    this.watchlistTvShow = const [],
    this.message = '',
  });

  WatchlistTvState copyWith({
    RequestState? status,
    List<Tv>? watchlistTvShow,
    String? message,
  }) {
    return WatchlistTvState(
      status: status ?? this.status,
      watchlistTvShow: watchlistTvShow ?? this.watchlistTvShow,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, watchlistTvShow, message];
}
