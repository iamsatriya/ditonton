import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/usecases/get_now_playing_movies.dart';
import 'package:ditonton/domain/usecases/get_popular_movies.dart';
import 'package:ditonton/domain/usecases/get_top_rated_movies.dart';
import 'package:ditonton/presentation/bloc/movie_list/movie_list_cubit.dart';
import 'package:ditonton/presentation/bloc/movie_list/movie_list_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_objects.dart';
import 'movie_list_cubit_test.mocks.dart';

/// Describes one of the cubit's three independent sections so pairwise
/// non-disturbance can be verified generically instead of via bespoke,
/// near-duplicate test bodies.
typedef _SectionSpec = ({
  String name,
  Future<void> Function(MovieListCubit) fetch,
  void Function() armSuccess,
  RequestState Function(MovieListState) stateOf,
  List<Movie> Function(MovieListState) moviesOf,
  MovieListState Function() seedLoaded,
});

@GenerateMocks([GetNowPlayingMovies, GetPopularMovies, GetTopRatedMovies])
void main() {
  late MockGetNowPlayingMovies mockGetNowPlayingMovies;
  late MockGetPopularMovies mockGetPopularMovies;
  late MockGetTopRatedMovies mockGetTopRatedMovies;
  late MovieListCubit cubit;

  setUp(() {
    mockGetNowPlayingMovies = MockGetNowPlayingMovies();
    mockGetPopularMovies = MockGetPopularMovies();
    mockGetTopRatedMovies = MockGetTopRatedMovies();
    cubit = MovieListCubit(
      getNowPlayingMovies: mockGetNowPlayingMovies,
      getPopularMovies: mockGetPopularMovies,
      getTopRatedMovies: mockGetTopRatedMovies,
    );
  });

  tearDown(() {
    cubit.close();
  });

  // Built fresh wherever used so closures always capture the current
  // (per-test) mock instances created in setUp above.
  List<_SectionSpec> sections() => [
        (
          name: 'nowPlaying',
          fetch: (c) => c.fetchNowPlayingMovies(),
          armSuccess: () => when(mockGetNowPlayingMovies.execute())
              .thenAnswer((_) async => Right(testMovieList)),
          stateOf: (s) => s.nowPlayingState,
          moviesOf: (s) => s.nowPlayingMovies,
          seedLoaded: () => MovieListState(
                nowPlayingState: RequestState.Loaded,
                nowPlayingMovies: testMovieList,
              ),
        ),
        (
          name: 'popular',
          fetch: (c) => c.fetchPopularMovies(),
          armSuccess: () => when(mockGetPopularMovies.execute())
              .thenAnswer((_) async => Right(testMovieList)),
          stateOf: (s) => s.popularMoviesState,
          moviesOf: (s) => s.popularMovies,
          seedLoaded: () => MovieListState(
                popularMoviesState: RequestState.Loaded,
                popularMovies: testMovieList,
              ),
        ),
        (
          name: 'topRated',
          fetch: (c) => c.fetchTopRatedMovies(),
          armSuccess: () => when(mockGetTopRatedMovies.execute())
              .thenAnswer((_) async => Right(testMovieList)),
          stateOf: (s) => s.topRatedMoviesState,
          moviesOf: (s) => s.topRatedMovies,
          seedLoaded: () => MovieListState(
                topRatedMoviesState: RequestState.Loaded,
                topRatedMovies: testMovieList,
              ),
        ),
      ];

  test('initial state should be empty', () {
    expect(cubit.state, const MovieListState());
  });

  group('now playing movies', () {
    blocTest<MovieListCubit, MovieListState>(
      'should emit [Loading, Loaded] when data is gotten successfully',
      build: () {
        when(mockGetNowPlayingMovies.execute())
            .thenAnswer((_) async => Right(testMovieList));
        return cubit;
      },
      act: (cubit) => cubit.fetchNowPlayingMovies(),
      expect: () => [
        isA<MovieListState>().having(
            (s) => s.nowPlayingState, 'nowPlayingState', RequestState.Loading),
        isA<MovieListState>()
            .having((s) => s.nowPlayingState, 'nowPlayingState',
                RequestState.Loaded)
            .having(
                (s) => s.nowPlayingMovies, 'nowPlayingMovies', testMovieList),
      ],
      verify: (_) {
        verify(mockGetNowPlayingMovies.execute());
      },
    );

    blocTest<MovieListCubit, MovieListState>(
      'should emit [Loading, Error] when data fetching fails',
      build: () {
        when(mockGetNowPlayingMovies.execute())
            .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
        return cubit;
      },
      act: (cubit) => cubit.fetchNowPlayingMovies(),
      expect: () => [
        isA<MovieListState>().having(
            (s) => s.nowPlayingState, 'nowPlayingState', RequestState.Loading),
        isA<MovieListState>()
            .having(
                (s) => s.nowPlayingState, 'nowPlayingState', RequestState.Error)
            .having((s) => s.message, 'message', 'Server Failure'),
      ],
      verify: (_) {
        verify(mockGetNowPlayingMovies.execute());
      },
    );
  });

  group('popular movies', () {
    blocTest<MovieListCubit, MovieListState>(
      'should emit [Loading, Loaded] when data is gotten successfully',
      build: () {
        when(mockGetPopularMovies.execute())
            .thenAnswer((_) async => Right(testMovieList));
        return cubit;
      },
      act: (cubit) => cubit.fetchPopularMovies(),
      expect: () => [
        isA<MovieListState>().having((s) => s.popularMoviesState,
            'popularMoviesState', RequestState.Loading),
        isA<MovieListState>()
            .having((s) => s.popularMoviesState, 'popularMoviesState',
                RequestState.Loaded)
            .having((s) => s.popularMovies, 'popularMovies', testMovieList),
      ],
      verify: (_) {
        verify(mockGetPopularMovies.execute());
      },
    );

    blocTest<MovieListCubit, MovieListState>(
      'should emit [Loading, Error] when data fetching fails',
      build: () {
        when(mockGetPopularMovies.execute())
            .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
        return cubit;
      },
      act: (cubit) => cubit.fetchPopularMovies(),
      expect: () => [
        isA<MovieListState>().having((s) => s.popularMoviesState,
            'popularMoviesState', RequestState.Loading),
        isA<MovieListState>()
            .having((s) => s.popularMoviesState, 'popularMoviesState',
                RequestState.Error)
            .having((s) => s.message, 'message', 'Server Failure'),
      ],
      verify: (_) {
        verify(mockGetPopularMovies.execute());
      },
    );

    blocTest<MovieListCubit, MovieListState>(
      'should not disturb now playing state when fetching popular movies',
      build: () {
        when(mockGetPopularMovies.execute())
            .thenAnswer((_) async => Right(testMovieList));
        return cubit;
      },
      seed: () => MovieListState(
        nowPlayingState: RequestState.Loaded,
        nowPlayingMovies: testMovieList,
      ),
      act: (cubit) => cubit.fetchPopularMovies(),
      expect: () => [
        isA<MovieListState>()
            .having((s) => s.popularMoviesState, 'popularMoviesState',
                RequestState.Loading)
            .having((s) => s.nowPlayingState, 'nowPlayingState',
                RequestState.Loaded)
            .having(
                (s) => s.nowPlayingMovies, 'nowPlayingMovies', testMovieList),
        isA<MovieListState>()
            .having((s) => s.popularMoviesState, 'popularMoviesState',
                RequestState.Loaded)
            .having((s) => s.popularMovies, 'popularMovies', testMovieList)
            .having((s) => s.nowPlayingState, 'nowPlayingState',
                RequestState.Loaded)
            .having(
                (s) => s.nowPlayingMovies, 'nowPlayingMovies', testMovieList),
      ],
    );
  });

  group('top rated movies', () {
    blocTest<MovieListCubit, MovieListState>(
      'should emit [Loading, Loaded] when data is gotten successfully',
      build: () {
        when(mockGetTopRatedMovies.execute())
            .thenAnswer((_) async => Right(testMovieList));
        return cubit;
      },
      act: (cubit) => cubit.fetchTopRatedMovies(),
      expect: () => [
        isA<MovieListState>().having((s) => s.topRatedMoviesState,
            'topRatedMoviesState', RequestState.Loading),
        isA<MovieListState>()
            .having((s) => s.topRatedMoviesState, 'topRatedMoviesState',
                RequestState.Loaded)
            .having((s) => s.topRatedMovies, 'topRatedMovies', testMovieList),
      ],
      verify: (_) {
        verify(mockGetTopRatedMovies.execute());
      },
    );

    blocTest<MovieListCubit, MovieListState>(
      'should emit [Loading, Error] when data fetching fails',
      build: () {
        when(mockGetTopRatedMovies.execute())
            .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
        return cubit;
      },
      act: (cubit) => cubit.fetchTopRatedMovies(),
      expect: () => [
        isA<MovieListState>().having((s) => s.topRatedMoviesState,
            'topRatedMoviesState', RequestState.Loading),
        isA<MovieListState>()
            .having((s) => s.topRatedMoviesState, 'topRatedMoviesState',
                RequestState.Error)
            .having((s) => s.message, 'message', 'Server Failure'),
      ],
      verify: (_) {
        verify(mockGetTopRatedMovies.execute());
      },
    );
  });

  group('composability across sections', () {
    // 'popular does not disturb an already-loaded nowPlaying' is covered
    // above; this covers the remaining 5 of the 6 ordered (actor, victim)
    // pairs so every section is proven not to clobber every other section.
    for (final victim in sections()) {
      for (final actor in sections()) {
        if (actor.name == victim.name) continue;
        if (actor.name == 'popular' && victim.name == 'nowPlaying') continue;

        blocTest<MovieListCubit, MovieListState>(
          'fetching ${actor.name} movies should not disturb an already-loaded ${victim.name} state',
          build: () {
            actor.armSuccess();
            return cubit;
          },
          seed: victim.seedLoaded,
          act: (cubit) => actor.fetch(cubit),
          expect: () => [
            isA<MovieListState>()
                .having((s) => actor.stateOf(s), '${actor.name}State',
                    RequestState.Loading)
                .having((s) => victim.stateOf(s), '${victim.name}State',
                    RequestState.Loaded)
                .having((s) => victim.moviesOf(s), '${victim.name}Movies',
                    testMovieList),
            isA<MovieListState>()
                .having((s) => actor.stateOf(s), '${actor.name}State',
                    RequestState.Loaded)
                .having((s) => actor.moviesOf(s), '${actor.name}Movies',
                    testMovieList)
                .having((s) => victim.stateOf(s), '${victim.name}State',
                    RequestState.Loaded)
                .having((s) => victim.moviesOf(s), '${victim.name}Movies',
                    testMovieList),
          ],
        );
      }
    }

    test(
        'firing all three fetches concurrently without awaiting between them '
        '(mirroring the home page initState call site) resolves every '
        'section to its own Loaded data with no cross-contamination', () async {
      final nowPlayingResult = <Movie>[testMovie];
      final popularResult = <Movie>[testMovie, testMovie];
      final topRatedResult = <Movie>[];

      when(mockGetNowPlayingMovies.execute())
          .thenAnswer((_) async => Right(nowPlayingResult));
      when(mockGetPopularMovies.execute())
          .thenAnswer((_) async => Right(popularResult));
      when(mockGetTopRatedMovies.execute())
          .thenAnswer((_) async => Right(topRatedResult));

      await Future.wait([
        cubit.fetchNowPlayingMovies(),
        cubit.fetchPopularMovies(),
        cubit.fetchTopRatedMovies(),
      ]);

      expect(cubit.state.nowPlayingState, RequestState.Loaded);
      expect(cubit.state.nowPlayingMovies, nowPlayingResult);
      expect(cubit.state.popularMoviesState, RequestState.Loaded);
      expect(cubit.state.popularMovies, popularResult);
      expect(cubit.state.topRatedMoviesState, RequestState.Loaded);
      expect(cubit.state.topRatedMovies, topRatedResult);
    });
  });
}
