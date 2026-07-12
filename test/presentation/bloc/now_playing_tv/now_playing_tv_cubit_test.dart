import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_now_playing_tv.dart';
import 'package:ditonton/presentation/bloc/now_playing_tv/now_playing_tv_cubit.dart';
import 'package:ditonton/presentation/bloc/now_playing_tv/now_playing_tv_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_objects.dart';
import 'now_playing_tv_cubit_test.mocks.dart';

@GenerateMocks([GetNowPlayingTv])
void main() {
  late MockGetNowPlayingTv mockGetNowPlayingTv;
  late NowPlayingTvCubit cubit;

  setUp(() {
    mockGetNowPlayingTv = MockGetNowPlayingTv();
    cubit = NowPlayingTvCubit(getNowPlayingTv: mockGetNowPlayingTv);
  });

  tearDown(() {
    cubit.close();
  });

  test('initial state should be empty', () {
    expect(cubit.state, const NowPlayingTvState());
  });

  blocTest<NowPlayingTvCubit, NowPlayingTvState>(
    'should emit [Loading, Loaded] when data is gotten successfully',
    build: () {
      when(mockGetNowPlayingTv.execute())
          .thenAnswer((_) async => Right(testTvList));
      return cubit;
    },
    act: (cubit) => cubit.fetchNowPlayingTvShow(),
    expect: () => [
      const NowPlayingTvState(status: RequestState.Loading),
      NowPlayingTvState(
        status: RequestState.Loaded,
        tvs: testTvList,
      ),
    ],
    verify: (_) {
      verify(mockGetNowPlayingTv.execute());
    },
  );

  blocTest<NowPlayingTvCubit, NowPlayingTvState>(
    'should emit [Loading, Error] when data fetching fails',
    build: () {
      when(mockGetNowPlayingTv.execute())
          .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
      return cubit;
    },
    act: (cubit) => cubit.fetchNowPlayingTvShow(),
    expect: () => [
      const NowPlayingTvState(status: RequestState.Loading),
      const NowPlayingTvState(
        status: RequestState.Error,
        message: 'Server Failure',
      ),
    ],
    verify: (_) {
      verify(mockGetNowPlayingTv.execute());
    },
  );
}
