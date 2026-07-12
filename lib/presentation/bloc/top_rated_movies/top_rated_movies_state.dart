import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:equatable/equatable.dart';

class TopRatedMoviesState extends Equatable {
  final RequestState status;
  final List<Movie> movies;
  final String message;

  const TopRatedMoviesState({
    this.status = RequestState.Empty,
    this.movies = const [],
    this.message = '',
  });

  TopRatedMoviesState copyWith({
    RequestState? status,
    List<Movie>? movies,
    String? message,
  }) {
    return TopRatedMoviesState(
      status: status ?? this.status,
      movies: movies ?? this.movies,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, movies, message];
}
