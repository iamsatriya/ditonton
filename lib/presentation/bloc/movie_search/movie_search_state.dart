import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:equatable/equatable.dart';

class MovieSearchState extends Equatable {
  final RequestState status;
  final List<Movie> searchResult;
  final String message;

  const MovieSearchState({
    this.status = RequestState.Empty,
    this.searchResult = const [],
    this.message = '',
  });

  MovieSearchState copyWith({
    RequestState? status,
    List<Movie>? searchResult,
    String? message,
  }) {
    return MovieSearchState(
      status: status ?? this.status,
      searchResult: searchResult ?? this.searchResult,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, searchResult, message];
}
