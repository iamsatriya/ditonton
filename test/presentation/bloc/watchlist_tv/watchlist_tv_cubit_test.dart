import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_watchlist_tv.dart';
import 'package:ditonton/presentation/bloc/watchlist_tv/watchlist_tv_cubit.dart';
import 'package:ditonton/presentation/bloc/watchlist_tv/watchlist_tv_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_objects.dart';
import 'watchlist_tv_cubit_test.mocks.dart';

@GenerateMocks([GetWatchlistTvShow])
void main() {
  late MockGetWatchlistTvShow mockGetWatchlistTvShow;
  late WatchlistTvCubit cubit;

  setUp(() {
    mockGetWatchlistTvShow = MockGetWatchlistTvShow();
    cubit = WatchlistTvCubit(getWatchlistTvShow: mockGetWatchlistTvShow);
  });

  tearDown(() {
    cubit.close();
  });

  test('initial state should be empty', () {
    expect(cubit.state, const WatchlistTvState());
  });

  blocTest<WatchlistTvCubit, WatchlistTvState>(
    'should emit [Loading, Loaded] when data is gotten successfully',
    build: () {
      when(mockGetWatchlistTvShow.execute())
          .thenAnswer((_) async => Right(testTvList));
      return cubit;
    },
    act: (cubit) => cubit.fetchWatchlistTvShow(),
    expect: () => [
      const WatchlistTvState(status: RequestState.Loading),
      WatchlistTvState(
        status: RequestState.Loaded,
        watchlistTvShow: testTvList,
      ),
    ],
    verify: (_) {
      verify(mockGetWatchlistTvShow.execute());
    },
  );

  blocTest<WatchlistTvCubit, WatchlistTvState>(
    'should emit [Loading, Error] when data fetching fails',
    build: () {
      when(mockGetWatchlistTvShow.execute())
          .thenAnswer((_) async => Left(DatabaseFailure("Can't get data")));
      return cubit;
    },
    act: (cubit) => cubit.fetchWatchlistTvShow(),
    expect: () => [
      const WatchlistTvState(status: RequestState.Loading),
      const WatchlistTvState(
        status: RequestState.Error,
        message: "Can't get data",
      ),
    ],
    verify: (_) {
      verify(mockGetWatchlistTvShow.execute());
    },
  );
}
