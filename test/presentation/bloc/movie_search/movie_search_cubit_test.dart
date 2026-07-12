import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/search_movies.dart';
import 'package:ditonton/presentation/bloc/movie_search/movie_search_cubit.dart';
import 'package:ditonton/presentation/bloc/movie_search/movie_search_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_objects.dart';
import 'movie_search_cubit_test.mocks.dart';

@GenerateMocks([SearchMovies])
void main() {
  late MockSearchMovies mockSearchMovies;
  late MovieSearchCubit cubit;

  setUp(() {
    mockSearchMovies = MockSearchMovies();
    cubit = MovieSearchCubit(searchMovies: mockSearchMovies);
  });

  tearDown(() {
    cubit.close();
  });

  final tQuery = 'spiderman';

  test('initial state should be empty', () {
    expect(cubit.state, const MovieSearchState());
  });

  group('search movies', () {
    blocTest<MovieSearchCubit, MovieSearchState>(
      'should emit [Loading, Loaded] when data is gotten successfully',
      build: () {
        when(mockSearchMovies.execute(tQuery))
            .thenAnswer((_) async => Right(testMovieList));
        return cubit;
      },
      act: (cubit) => cubit.fetchMovieSearch(tQuery),
      expect: () => [
        const MovieSearchState(status: RequestState.Loading),
        MovieSearchState(
          status: RequestState.Loaded,
          searchResult: testMovieList,
        ),
      ],
      verify: (_) {
        verify(mockSearchMovies.execute(tQuery));
      },
    );

    blocTest<MovieSearchCubit, MovieSearchState>(
      'should emit [Loading, Error] when data fetching fails',
      build: () {
        when(mockSearchMovies.execute(tQuery))
            .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
        return cubit;
      },
      act: (cubit) => cubit.fetchMovieSearch(tQuery),
      expect: () => [
        const MovieSearchState(status: RequestState.Loading),
        const MovieSearchState(
          status: RequestState.Error,
          message: 'Server Failure',
        ),
      ],
      verify: (_) {
        verify(mockSearchMovies.execute(tQuery));
      },
    );

    blocTest<MovieSearchCubit, MovieSearchState>(
      'should emit the initial state when reset is called',
      build: () {
        when(mockSearchMovies.execute(tQuery))
            .thenAnswer((_) async => Right(testMovieList));
        return cubit;
      },
      act: (cubit) async {
        await cubit.fetchMovieSearch(tQuery);
        cubit.resetMovieSearch();
      },
      expect: () => [
        const MovieSearchState(status: RequestState.Loading),
        MovieSearchState(
          status: RequestState.Loaded,
          searchResult: testMovieList,
        ),
        const MovieSearchState(),
      ],
    );
  });
}
