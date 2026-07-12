import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:equatable/equatable.dart';

class WatchlistMovieState extends Equatable {
  final RequestState status;
  final List<Movie> watchlistMovies;
  final String message;

  const WatchlistMovieState({
    this.status = RequestState.Empty,
    this.watchlistMovies = const [],
    this.message = '',
  });

  WatchlistMovieState copyWith({
    RequestState? status,
    List<Movie>? watchlistMovies,
    String? message,
  }) {
    return WatchlistMovieState(
      status: status ?? this.status,
      watchlistMovies: watchlistMovies ?? this.watchlistMovies,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, watchlistMovies, message];
}
