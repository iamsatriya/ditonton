import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_top_rated_tv.dart';
import 'package:ditonton/presentation/bloc/top_rated_tv/top_rated_tv_cubit.dart';
import 'package:ditonton/presentation/bloc/top_rated_tv/top_rated_tv_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_objects.dart';
import 'top_rated_tv_cubit_test.mocks.dart';

@GenerateMocks([GetTopRatedTv])
void main() {
  late MockGetTopRatedTv mockGetTopRatedTv;
  late TopRatedTvCubit cubit;

  setUp(() {
    mockGetTopRatedTv = MockGetTopRatedTv();
    cubit = TopRatedTvCubit(getTopRatedTv: mockGetTopRatedTv);
  });

  tearDown(() {
    cubit.close();
  });

  test('initial state should be empty', () {
    expect(cubit.state, const TopRatedTvState());
  });

  blocTest<TopRatedTvCubit, TopRatedTvState>(
    'should emit [Loading, Loaded] when data is gotten successfully',
    build: () {
      when(mockGetTopRatedTv.execute())
          .thenAnswer((_) async => Right(testTvList));
      return cubit;
    },
    act: (cubit) => cubit.fetchTopRatedTvShow(),
    expect: () => [
      const TopRatedTvState(status: RequestState.Loading),
      TopRatedTvState(
        status: RequestState.Loaded,
        tvs: testTvList,
      ),
    ],
    verify: (_) {
      verify(mockGetTopRatedTv.execute());
    },
  );

  blocTest<TopRatedTvCubit, TopRatedTvState>(
    'should emit [Loading, Error] when data fetching fails',
    build: () {
      when(mockGetTopRatedTv.execute())
          .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
      return cubit;
    },
    act: (cubit) => cubit.fetchTopRatedTvShow(),
    expect: () => [
      const TopRatedTvState(status: RequestState.Loading),
      const TopRatedTvState(
        status: RequestState.Error,
        message: 'Server Failure',
      ),
    ],
    verify: (_) {
      verify(mockGetTopRatedTv.execute());
    },
  );
}
