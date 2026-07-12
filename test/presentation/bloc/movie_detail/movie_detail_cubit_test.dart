import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/usecases/get_movie_detail.dart';
import 'package:ditonton/domain/usecases/get_movie_recommendations.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist.dart';
import 'package:ditonton/domain/usecases/save_watchlist.dart';
import 'package:ditonton/presentation/bloc/movie_detail/movie_detail_cubit.dart';
import 'package:ditonton/presentation/bloc/movie_detail/movie_detail_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_objects.dart';
import 'movie_detail_cubit_test.mocks.dart';

@GenerateMocks([
  GetMovieDetail,
  GetMovieRecommendations,
  GetWatchListStatus,
  SaveWatchlist,
  RemoveWatchlist,
])
void main() {
  late MockGetMovieDetail mockGetMovieDetail;
  late MockGetMovieRecommendations mockGetMovieRecommendations;
  late MockGetWatchListStatus mockGetWatchlistStatus;
  late MockSaveWatchlist mockSaveWatchlist;
  late MockRemoveWatchlist mockRemoveWatchlist;
  late MovieDetailCubit cubit;

  final tId = 1;
  final tMovies = <Movie>[testMovie];

  setUp(() {
    mockGetMovieDetail = MockGetMovieDetail();
    mockGetMovieRecommendations = MockGetMovieRecommendations();
    mockGetWatchlistStatus = MockGetWatchListStatus();
    mockSaveWatchlist = MockSaveWatchlist();
    mockRemoveWatchlist = MockRemoveWatchlist();
    cubit = MovieDetailCubit(
      getMovieDetail: mockGetMovieDetail,
      getMovieRecommendations: mockGetMovieRecommendations,
      getWatchListStatus: mockGetWatchlistStatus,
      saveWatchlist: mockSaveWatchlist,
      removeWatchlist: mockRemoveWatchlist,
    );
  });

  tearDown(() {
    cubit.close();
  });

  test('initial state should be empty', () {
    expect(cubit.state, const MovieDetailState());
  });

  group('fetchMovieDetail', () {
    blocTest<MovieDetailCubit, MovieDetailState>(
      'should call both usecases and emit [Loading, Loaded] with detail and '
      'recommendations when both succeed',
      build: () {
        when(mockGetMovieDetail.execute(tId))
            .thenAnswer((_) async => Right(testMovieDetail));
        when(mockGetMovieRecommendations.execute(tId))
            .thenAnswer((_) async => Right(tMovies));
        return cubit;
      },
      act: (cubit) => cubit.fetchMovieDetail(tId),
      expect: () => [
        isA<MovieDetailState>()
            .having((s) => s.detailState, 'detailState', RequestState.Loading),
        isA<MovieDetailState>()
            .having((s) => s.detail, 'detail', testMovieDetail)
            .having((s) => s.recommendationState, 'recommendationState',
                RequestState.Loading),
        isA<MovieDetailState>()
            .having((s) => s.detailState, 'detailState', RequestState.Loaded)
            .having((s) => s.recommendationState, 'recommendationState',
                RequestState.Loaded)
            .having((s) => s.recommendations, 'recommendations', tMovies),
      ],
      verify: (_) {
        verify(mockGetMovieDetail.execute(tId));
        verify(mockGetMovieRecommendations.execute(tId));
      },
    );

    blocTest<MovieDetailCubit, MovieDetailState>(
      'should emit [Loading, Error] with detailMessage and discard the '
      'recommendation result when the detail fetch fails',
      build: () {
        when(mockGetMovieDetail.execute(tId))
            .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
        when(mockGetMovieRecommendations.execute(tId))
            .thenAnswer((_) async => Right(tMovies));
        return cubit;
      },
      act: (cubit) => cubit.fetchMovieDetail(tId),
      expect: () => [
        isA<MovieDetailState>()
            .having((s) => s.detailState, 'detailState', RequestState.Loading),
        isA<MovieDetailState>()
            .having((s) => s.detailState, 'detailState', RequestState.Error)
            .having((s) => s.detailMessage, 'detailMessage', 'Server Failure')
            .having((s) => s.recommendationState, 'recommendationState',
                RequestState.Empty)
            // regression guard for the shared-message bug: the
            // recommendation message must stay untouched by a detail error.
            .having((s) => s.recommendationMessage, 'recommendationMessage',
                isNot('Server Failure')),
      ],
      verify: (_) {
        verify(mockGetMovieDetail.execute(tId));
      },
    );

    blocTest<MovieDetailCubit, MovieDetailState>(
      'should emit [Loading, Loading, Loaded] with recommendationState=Error '
      'and recommendationMessage set while detailState still reaches Loaded, '
      'without clobbering detailMessage (regression guard for shared-message bug)',
      build: () {
        when(mockGetMovieDetail.execute(tId))
            .thenAnswer((_) async => Right(testMovieDetail));
        when(mockGetMovieRecommendations.execute(tId))
            .thenAnswer((_) async => Left(ServerFailure('Recommendation Failure')));
        return cubit;
      },
      act: (cubit) => cubit.fetchMovieDetail(tId),
      expect: () => [
        isA<MovieDetailState>()
            .having((s) => s.detailState, 'detailState', RequestState.Loading),
        isA<MovieDetailState>()
            .having((s) => s.detail, 'detail', testMovieDetail)
            .having((s) => s.recommendationState, 'recommendationState',
                RequestState.Loading),
        isA<MovieDetailState>()
            .having((s) => s.detailState, 'detailState', RequestState.Loaded)
            .having((s) => s.recommendationState, 'recommendationState',
                RequestState.Error)
            .having((s) => s.recommendationMessage, 'recommendationMessage',
                'Recommendation Failure')
            // regression guard: detailMessage must remain independent of the
            // recommendation error.
            .having((s) => s.detailMessage, 'detailMessage',
                isNot('Recommendation Failure')),
      ],
    );
  });

  group('addWatchlist', () {
    blocTest<MovieDetailCubit, MovieDetailState>(
      'should emit watchlistActionStatus=Success, update isAddedToWatchlist '
      'via the chained loadWatchlistStatus call, then reset '
      'watchlistActionStatus back to None when saveWatchlist succeeds',
      build: () {
        when(mockSaveWatchlist.execute(testMovieDetail))
            .thenAnswer((_) async => Right('A message unlike the old constant'));
        when(mockGetWatchlistStatus.execute(testMovieDetail.id))
            .thenAnswer((_) async => true);
        return cubit;
      },
      act: (cubit) => cubit.addWatchlist(testMovieDetail),
      expect: () => [
        isA<MovieDetailState>()
            .having((s) => s.watchlistActionStatus, 'watchlistActionStatus',
                WatchlistActionStatus.Success)
            .having((s) => s.watchlistMessage, 'watchlistMessage',
                'A message unlike the old constant'),
        isA<MovieDetailState>()
            .having((s) => s.isAddedToWatchlist, 'isAddedToWatchlist', true),
        // Regression guard for the "stuck status" bug: the cubit is an
        // app-lifetime singleton and the page's `listenWhen` only fires on
        // an actual value change, so without this reset a second
        // consecutive Success would never re-trigger the SnackBar.
        isA<MovieDetailState>().having((s) => s.watchlistActionStatus,
            'watchlistActionStatus', WatchlistActionStatus.None),
      ],
      verify: (_) {
        verify(mockSaveWatchlist.execute(testMovieDetail));
        verify(mockGetWatchlistStatus.execute(testMovieDetail.id));
      },
    );

    blocTest<MovieDetailCubit, MovieDetailState>(
      'should emit watchlistActionStatus=Failure then reset back to None '
      'when saveWatchlist fails',
      build: () {
        when(mockSaveWatchlist.execute(testMovieDetail))
            .thenAnswer((_) async => Left(DatabaseFailure('Failed')));
        // Deliberately differs from the isAddedToWatchlist=false default so
        // the chained loadWatchlistStatus call produces a distinct, visibly
        // asserted second emission (Cubit.emit dedupes equal states).
        when(mockGetWatchlistStatus.execute(testMovieDetail.id))
            .thenAnswer((_) async => true);
        return cubit;
      },
      act: (cubit) => cubit.addWatchlist(testMovieDetail),
      expect: () => [
        isA<MovieDetailState>()
            .having((s) => s.watchlistActionStatus, 'watchlistActionStatus',
                WatchlistActionStatus.Failure)
            .having((s) => s.watchlistMessage, 'watchlistMessage', 'Failed'),
        isA<MovieDetailState>()
            .having((s) => s.isAddedToWatchlist, 'isAddedToWatchlist', true),
        isA<MovieDetailState>().having((s) => s.watchlistActionStatus,
            'watchlistActionStatus', WatchlistActionStatus.None),
      ],
    );
  });

  group('removeFromWatchlist', () {
    blocTest<MovieDetailCubit, MovieDetailState>(
      'should emit watchlistActionStatus=Success, update isAddedToWatchlist '
      'via the chained loadWatchlistStatus call, then reset '
      'watchlistActionStatus back to None when removeWatchlist succeeds',
      build: () {
        when(mockRemoveWatchlist.execute(testMovieDetail))
            .thenAnswer((_) async => Right('Another non-legacy message'));
        // Deliberately differs from the isAddedToWatchlist=false default so
        // the chained loadWatchlistStatus call produces a distinct, visibly
        // asserted second emission (Cubit.emit dedupes equal states).
        when(mockGetWatchlistStatus.execute(testMovieDetail.id))
            .thenAnswer((_) async => true);
        return cubit;
      },
      act: (cubit) => cubit.removeFromWatchlist(testMovieDetail),
      expect: () => [
        isA<MovieDetailState>()
            .having((s) => s.watchlistActionStatus, 'watchlistActionStatus',
                WatchlistActionStatus.Success)
            .having((s) => s.watchlistMessage, 'watchlistMessage',
                'Another non-legacy message'),
        isA<MovieDetailState>()
            .having((s) => s.isAddedToWatchlist, 'isAddedToWatchlist', true),
        isA<MovieDetailState>().having((s) => s.watchlistActionStatus,
            'watchlistActionStatus', WatchlistActionStatus.None),
      ],
      verify: (_) {
        verify(mockRemoveWatchlist.execute(testMovieDetail));
        verify(mockGetWatchlistStatus.execute(testMovieDetail.id));
      },
    );

    blocTest<MovieDetailCubit, MovieDetailState>(
      'should emit watchlistActionStatus=Failure then reset back to None '
      'when removeWatchlist fails',
      build: () {
        when(mockRemoveWatchlist.execute(testMovieDetail))
            .thenAnswer((_) async => Left(DatabaseFailure('Failed')));
        when(mockGetWatchlistStatus.execute(testMovieDetail.id))
            .thenAnswer((_) async => true);
        return cubit;
      },
      act: (cubit) => cubit.removeFromWatchlist(testMovieDetail),
      expect: () => [
        isA<MovieDetailState>()
            .having((s) => s.watchlistActionStatus, 'watchlistActionStatus',
                WatchlistActionStatus.Failure)
            .having((s) => s.watchlistMessage, 'watchlistMessage', 'Failed'),
        isA<MovieDetailState>()
            .having((s) => s.isAddedToWatchlist, 'isAddedToWatchlist', true),
        isA<MovieDetailState>().having((s) => s.watchlistActionStatus,
            'watchlistActionStatus', WatchlistActionStatus.None),
      ],
    );
  });

  group('watchlistActionStatus one-shot pulse (regression guard)', () {
    // MovieDetailCubit is an app-lifetime singleton (registered once, provided
    // once at the MultiProvider root) and the page's
    // `listenWhen: previous.watchlistActionStatus != current.watchlistActionStatus`
    // only fires on an actual value change. Without resetting to None after
    // each action, a second consecutive action with the same outcome (e.g.
    // add-then-remove, both succeeding) would never satisfy that inequality
    // check and the SnackBar/AlertDialog would silently fail to show the
    // second time. This test drives both actions on the SAME cubit instance
    // (mirroring the singleton) and asserts a genuine None -> Success
    // transition happens twice, not just once.
    blocTest<MovieDetailCubit, MovieDetailState>(
      'calling addWatchlist then removeFromWatchlist on the same instance '
      '(both succeeding) should each produce a fresh None -> Success '
      'transition instead of leaving watchlistActionStatus stuck at Success',
      build: () {
        when(mockSaveWatchlist.execute(testMovieDetail))
            .thenAnswer((_) async => Right('Added'));
        when(mockRemoveWatchlist.execute(testMovieDetail))
            .thenAnswer((_) async => Right('Removed'));
        when(mockGetWatchlistStatus.execute(testMovieDetail.id))
            .thenAnswer((_) async => true);
        return cubit;
      },
      act: (cubit) async {
        await cubit.addWatchlist(testMovieDetail);
        await cubit.removeFromWatchlist(testMovieDetail);
      },
      expect: () => [
        // addWatchlist: fold -> Success
        isA<MovieDetailState>().having((s) => s.watchlistActionStatus,
            'watchlistActionStatus', WatchlistActionStatus.Success),
        // addWatchlist: chained loadWatchlistStatus
        isA<MovieDetailState>()
            .having((s) => s.isAddedToWatchlist, 'isAddedToWatchlist', true),
        // addWatchlist: reset back to None
        isA<MovieDetailState>().having((s) => s.watchlistActionStatus,
            'watchlistActionStatus', WatchlistActionStatus.None),
        // removeFromWatchlist: fold -> Success again. This is the state that
        // the OLD (buggy) code could never reach as a detected transition,
        // because the previous entry here is None (not still Success), so
        // `previous != current` is genuinely true.
        isA<MovieDetailState>()
            .having((s) => s.watchlistActionStatus, 'watchlistActionStatus',
                WatchlistActionStatus.Success)
            .having((s) => s.watchlistMessage, 'watchlistMessage', 'Removed'),
        // removeFromWatchlist: reset back to None again, ready for a third
        // action to repeat the same real transition.
        isA<MovieDetailState>().having((s) => s.watchlistActionStatus,
            'watchlistActionStatus', WatchlistActionStatus.None),
      ],
    );
  });

  group('loadWatchlistStatus', () {
    blocTest<MovieDetailCubit, MovieDetailState>(
      'should emit isAddedToWatchlist=true when the usecase returns true',
      build: () {
        when(mockGetWatchlistStatus.execute(tId))
            .thenAnswer((_) async => true);
        return cubit;
      },
      act: (cubit) => cubit.loadWatchlistStatus(tId),
      expect: () => [
        isA<MovieDetailState>()
            .having((s) => s.isAddedToWatchlist, 'isAddedToWatchlist', true),
      ],
    );

    blocTest<MovieDetailCubit, MovieDetailState>(
      'should emit isAddedToWatchlist=false when the usecase returns false',
      build: () {
        when(mockGetWatchlistStatus.execute(tId))
            .thenAnswer((_) async => false);
        return cubit;
      },
      act: (cubit) => cubit.loadWatchlistStatus(tId),
      expect: () => [
        isA<MovieDetailState>()
            .having((s) => s.isAddedToWatchlist, 'isAddedToWatchlist', false),
      ],
    );
  });
}
