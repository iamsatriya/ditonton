import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_popular_tv.dart';
import 'package:ditonton/presentation/bloc/popular_tv/popular_tv_cubit.dart';
import 'package:ditonton/presentation/bloc/popular_tv/popular_tv_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_objects.dart';
import 'popular_tv_cubit_test.mocks.dart';

@GenerateMocks([GetPopularTv])
void main() {
  late MockGetPopularTv mockGetPopularTv;
  late PopularTvCubit cubit;

  setUp(() {
    mockGetPopularTv = MockGetPopularTv();
    cubit = PopularTvCubit(getPopularTv: mockGetPopularTv);
  });

  tearDown(() {
    cubit.close();
  });

  test('initial state should be empty', () {
    expect(cubit.state, const PopularTvState());
  });

  blocTest<PopularTvCubit, PopularTvState>(
    'should emit [Loading, Loaded] when data is gotten successfully',
    build: () {
      when(mockGetPopularTv.execute())
          .thenAnswer((_) async => Right(testTvList));
      return cubit;
    },
    act: (cubit) => cubit.fetchPopularTvShow(),
    expect: () => [
      const PopularTvState(status: RequestState.Loading),
      PopularTvState(
        status: RequestState.Loaded,
        tvs: testTvList,
      ),
    ],
    verify: (_) {
      verify(mockGetPopularTv.execute());
    },
  );

  blocTest<PopularTvCubit, PopularTvState>(
    'should emit [Loading, Error] when data fetching fails',
    build: () {
      when(mockGetPopularTv.execute())
          .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
      return cubit;
    },
    act: (cubit) => cubit.fetchPopularTvShow(),
    expect: () => [
      const PopularTvState(status: RequestState.Loading),
      const PopularTvState(
        status: RequestState.Error,
        message: 'Server Failure',
      ),
    ],
    verify: (_) {
      verify(mockGetPopularTv.execute());
    },
  );

  blocTest<PopularTvCubit, PopularTvState>(
    'should clear stale error message when a subsequent fetch succeeds',
    build: () {
      when(mockGetPopularTv.execute())
          .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
      return cubit;
    },
    act: (cubit) async {
      await cubit.fetchPopularTvShow();
      when(mockGetPopularTv.execute())
          .thenAnswer((_) async => Right(testTvList));
      await cubit.fetchPopularTvShow();
    },
    expect: () => [
      const PopularTvState(status: RequestState.Loading),
      const PopularTvState(
        status: RequestState.Error,
        message: 'Server Failure',
      ),
      const PopularTvState(
        status: RequestState.Loading,
        message: '',
      ),
      PopularTvState(
        status: RequestState.Loaded,
        tvs: testTvList,
      ),
    ],
    verify: (_) {
      verify(mockGetPopularTv.execute()).called(2);
    },
  );
}
