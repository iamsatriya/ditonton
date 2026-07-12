import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/search_movies.dart';
import 'package:ditonton/presentation/bloc/movie_search/movie_search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MovieSearchCubit extends Cubit<MovieSearchState> {
  final SearchMovies searchMovies;

  MovieSearchCubit({required this.searchMovies})
      : super(const MovieSearchState());

  Future<void> fetchMovieSearch(String query) async {
    // message is intentionally NOT cleared here (unlike TvSearchCubit) to
    // match the original MovieSearchNotifier's behavior.
    emit(state.copyWith(status: RequestState.Loading));

    final result = await searchMovies.execute(query);
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: RequestState.Error,
          message: failure.message,
        ));
      },
      (data) {
        emit(state.copyWith(
          status: RequestState.Loaded,
          searchResult: data,
        ));
      },
    );
  }

  void resetMovieSearch() {
    emit(const MovieSearchState());
  }
}
