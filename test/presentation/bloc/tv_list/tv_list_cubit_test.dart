import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/get_now_playing_tv.dart';
import 'package:ditonton/domain/usecases/get_popular_tv.dart';
import 'package:ditonton/domain/usecases/get_top_rated_tv.dart';
import 'package:ditonton/presentation/bloc/tv_list/tv_list_cubit.dart';
import 'package:ditonton/presentation/bloc/tv_list/tv_list_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_objects.dart';
import 'tv_list_cubit_test.mocks.dart';

/// Describes one of the cubit's three independent sections so pairwise
/// non-disturbance can be verified generically instead of via bespoke,
/// near-duplicate test bodies.
typedef _SectionSpec = ({
  String name,
  Future<void> Function(TvListCubit) fetch,
  void Function() armSuccess,
  RequestState Function(TvListState) stateOf,
  List<Tv> Function(TvListState) tvShowOf,
  TvListState Function() seedLoaded,
});

@GenerateMocks([GetNowPlayingTv, GetTopRatedTv, GetPopularTv])
void main() {
  late MockGetNowPlayingTv mockGetNowPlayingTv;
  late MockGetTopRatedTv mockGetTopRatedTv;
  late MockGetPopularTv mockGetPopularTv;
  late TvListCubit cubit;

  setUp(() {
    mockGetNowPlayingTv = MockGetNowPlayingTv();
    mockGetTopRatedTv = MockGetTopRatedTv();
    mockGetPopularTv = MockGetPopularTv();
    cubit = TvListCubit(
      getNowPlayingTv: mockGetNowPlayingTv,
      getTopRatedTv: mockGetTopRatedTv,
      getPopularTv: mockGetPopularTv,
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
          fetch: (c) => c.fetchNowPlayingTv(),
          armSuccess: () => when(mockGetNowPlayingTv.execute())
              .thenAnswer((_) async => Right(testTvList)),
          stateOf: (s) => s.nowPlayingState,
          tvShowOf: (s) => s.nowPlayingTvShow,
          seedLoaded: () => TvListState(
                nowPlayingState: RequestState.Loaded,
                nowPlayingTvShow: testTvList,
              ),
        ),
        (
          name: 'popular',
          fetch: (c) => c.fetchPopularTv(),
          armSuccess: () => when(mockGetPopularTv.execute())
              .thenAnswer((_) async => Right(testTvList)),
          stateOf: (s) => s.popularState,
          tvShowOf: (s) => s.popularTvShow,
          seedLoaded: () => TvListState(
                popularState: RequestState.Loaded,
                popularTvShow: testTvList,
              ),
        ),
        (
          name: 'topRated',
          fetch: (c) => c.fetchTopRatedTv(),
          armSuccess: () => when(mockGetTopRatedTv.execute())
              .thenAnswer((_) async => Right(testTvList)),
          stateOf: (s) => s.topRatedState,
          tvShowOf: (s) => s.topRatedTvShow,
          seedLoaded: () => TvListState(
                topRatedState: RequestState.Loaded,
                topRatedTvShow: testTvList,
              ),
        ),
      ];

  test('initial state should be empty', () {
    expect(cubit.state, const TvListState());
  });

  group('now playing tv', () {
    blocTest<TvListCubit, TvListState>(
      'should emit [Loading, Loaded] when data is gotten successfully',
      build: () {
        when(mockGetNowPlayingTv.execute())
            .thenAnswer((_) async => Right(testTvList));
        return cubit;
      },
      act: (cubit) => cubit.fetchNowPlayingTv(),
      expect: () => [
        isA<TvListState>().having(
            (s) => s.nowPlayingState, 'nowPlayingState', RequestState.Loading),
        isA<TvListState>()
            .having((s) => s.nowPlayingState, 'nowPlayingState',
                RequestState.Loaded)
            .having(
                (s) => s.nowPlayingTvShow, 'nowPlayingTvShow', testTvList),
      ],
      verify: (_) {
        verify(mockGetNowPlayingTv.execute());
      },
    );

    blocTest<TvListCubit, TvListState>(
      'should emit [Loading, Error] when data fetching fails',
      build: () {
        when(mockGetNowPlayingTv.execute())
            .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
        return cubit;
      },
      act: (cubit) => cubit.fetchNowPlayingTv(),
      expect: () => [
        isA<TvListState>().having(
            (s) => s.nowPlayingState, 'nowPlayingState', RequestState.Loading),
        isA<TvListState>()
            .having(
                (s) => s.nowPlayingState, 'nowPlayingState', RequestState.Error)
            .having((s) => s.message, 'message', 'Server Failure'),
      ],
      verify: (_) {
        verify(mockGetNowPlayingTv.execute());
      },
    );
  });

  group('popular tv', () {
    blocTest<TvListCubit, TvListState>(
      'should emit [Loading, Loaded] when data is gotten successfully',
      build: () {
        when(mockGetPopularTv.execute())
            .thenAnswer((_) async => Right(testTvList));
        return cubit;
      },
      act: (cubit) => cubit.fetchPopularTv(),
      expect: () => [
        isA<TvListState>().having(
            (s) => s.popularState, 'popularState', RequestState.Loading),
        isA<TvListState>()
            .having(
                (s) => s.popularState, 'popularState', RequestState.Loaded)
            .having((s) => s.popularTvShow, 'popularTvShow', testTvList),
      ],
      verify: (_) {
        verify(mockGetPopularTv.execute());
      },
    );

    blocTest<TvListCubit, TvListState>(
      'should emit [Loading, Error] when data fetching fails',
      build: () {
        when(mockGetPopularTv.execute())
            .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
        return cubit;
      },
      act: (cubit) => cubit.fetchPopularTv(),
      expect: () => [
        isA<TvListState>().having(
            (s) => s.popularState, 'popularState', RequestState.Loading),
        isA<TvListState>()
            .having(
                (s) => s.popularState, 'popularState', RequestState.Error)
            .having((s) => s.message, 'message', 'Server Failure'),
      ],
      verify: (_) {
        verify(mockGetPopularTv.execute());
      },
    );

    blocTest<TvListCubit, TvListState>(
      'should not disturb now playing state when fetching popular tv',
      build: () {
        when(mockGetPopularTv.execute())
            .thenAnswer((_) async => Right(testTvList));
        return cubit;
      },
      seed: () => TvListState(
        nowPlayingState: RequestState.Loaded,
        nowPlayingTvShow: testTvList,
      ),
      act: (cubit) => cubit.fetchPopularTv(),
      expect: () => [
        isA<TvListState>()
            .having((s) => s.popularState, 'popularState',
                RequestState.Loading)
            .having((s) => s.nowPlayingState, 'nowPlayingState',
                RequestState.Loaded)
            .having(
                (s) => s.nowPlayingTvShow, 'nowPlayingTvShow', testTvList),
        isA<TvListState>()
            .having((s) => s.popularState, 'popularState',
                RequestState.Loaded)
            .having((s) => s.popularTvShow, 'popularTvShow', testTvList)
            .having((s) => s.nowPlayingState, 'nowPlayingState',
                RequestState.Loaded)
            .having(
                (s) => s.nowPlayingTvShow, 'nowPlayingTvShow', testTvList),
      ],
    );
  });

  group('top rated tv', () {
    blocTest<TvListCubit, TvListState>(
      'should emit [Loading, Loaded] when data is gotten successfully',
      build: () {
        when(mockGetTopRatedTv.execute())
            .thenAnswer((_) async => Right(testTvList));
        return cubit;
      },
      act: (cubit) => cubit.fetchTopRatedTv(),
      expect: () => [
        isA<TvListState>().having(
            (s) => s.topRatedState, 'topRatedState', RequestState.Loading),
        isA<TvListState>()
            .having(
                (s) => s.topRatedState, 'topRatedState', RequestState.Loaded)
            .having((s) => s.topRatedTvShow, 'topRatedTvShow', testTvList),
      ],
      verify: (_) {
        verify(mockGetTopRatedTv.execute());
      },
    );

    blocTest<TvListCubit, TvListState>(
      'should emit [Loading, Error] when data fetching fails',
      build: () {
        when(mockGetTopRatedTv.execute())
            .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
        return cubit;
      },
      act: (cubit) => cubit.fetchTopRatedTv(),
      expect: () => [
        isA<TvListState>().having(
            (s) => s.topRatedState, 'topRatedState', RequestState.Loading),
        isA<TvListState>()
            .having(
                (s) => s.topRatedState, 'topRatedState', RequestState.Error)
            .having((s) => s.message, 'message', 'Server Failure'),
      ],
      verify: (_) {
        verify(mockGetTopRatedTv.execute());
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

        blocTest<TvListCubit, TvListState>(
          'fetching ${actor.name} tv should not disturb an already-loaded ${victim.name} state',
          build: () {
            actor.armSuccess();
            return cubit;
          },
          seed: victim.seedLoaded,
          act: (cubit) => actor.fetch(cubit),
          expect: () => [
            isA<TvListState>()
                .having((s) => actor.stateOf(s), '${actor.name}State',
                    RequestState.Loading)
                .having((s) => victim.stateOf(s), '${victim.name}State',
                    RequestState.Loaded)
                .having((s) => victim.tvShowOf(s), '${victim.name}TvShow',
                    testTvList),
            isA<TvListState>()
                .having((s) => actor.stateOf(s), '${actor.name}State',
                    RequestState.Loaded)
                .having((s) => actor.tvShowOf(s), '${actor.name}TvShow',
                    testTvList)
                .having((s) => victim.stateOf(s), '${victim.name}State',
                    RequestState.Loaded)
                .having((s) => victim.tvShowOf(s), '${victim.name}TvShow',
                    testTvList),
          ],
        );
      }
    }

    test(
        'firing all three fetches concurrently without awaiting between them '
        '(mirroring the home page initState call site) resolves every '
        'section to its own Loaded data with no cross-contamination', () async {
      final nowPlayingResult = <Tv>[testTv];
      final popularResult = <Tv>[testTv, testTv];
      final topRatedResult = <Tv>[];

      when(mockGetNowPlayingTv.execute())
          .thenAnswer((_) async => Right(nowPlayingResult));
      when(mockGetPopularTv.execute())
          .thenAnswer((_) async => Right(popularResult));
      when(mockGetTopRatedTv.execute())
          .thenAnswer((_) async => Right(topRatedResult));

      await Future.wait([
        cubit.fetchNowPlayingTv(),
        cubit.fetchPopularTv(),
        cubit.fetchTopRatedTv(),
      ]);

      expect(cubit.state.nowPlayingState, RequestState.Loaded);
      expect(cubit.state.nowPlayingTvShow, nowPlayingResult);
      expect(cubit.state.popularState, RequestState.Loaded);
      expect(cubit.state.popularTvShow, popularResult);
      expect(cubit.state.topRatedState, RequestState.Loaded);
      expect(cubit.state.topRatedTvShow, topRatedResult);
    });
  });

  group('message reset on Loading', () {
    // Unlike MovieListCubit, TvListCubit clears `message` on every Loading
    // emit, matching the old TvListNotifier's behavior (which reset
    // `_message = ''` in all three fetch methods). Pinning this here so it
    // isn't silently "fixed" into MovieListCubit's opposite behavior.
    blocTest<TvListCubit, TvListState>(
      'fetchNowPlayingTv clears a stale message from a prior failure',
      build: () {
        when(mockGetNowPlayingTv.execute())
            .thenAnswer((_) async => Right(testTvList));
        return cubit;
      },
      seed: () => const TvListState(message: 'stale error'),
      act: (cubit) => cubit.fetchNowPlayingTv(),
      expect: () => [
        isA<TvListState>()
            .having((s) => s.nowPlayingState, 'nowPlayingState',
                RequestState.Loading)
            .having((s) => s.message, 'message', ''),
        isA<TvListState>().having(
            (s) => s.nowPlayingState, 'nowPlayingState', RequestState.Loaded),
      ],
    );
  });
}
