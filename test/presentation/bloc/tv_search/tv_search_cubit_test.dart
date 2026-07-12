import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/search_tv.dart';
import 'package:ditonton/presentation/bloc/tv_search/tv_search_cubit.dart';
import 'package:ditonton/presentation/bloc/tv_search/tv_search_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../../dummy_data/dummy_objects.dart';
import 'tv_search_cubit_test.mocks.dart';

@GenerateMocks([SearchTv])
void main() {
  late MockSearchTv mockSearchTv;
  late TvSearchCubit cubit;

  setUp(() {
    mockSearchTv = MockSearchTv();
    cubit = TvSearchCubit(searchTv: mockSearchTv);
  });

  tearDown(() {
    cubit.close();
  });

  final tQuery = 'game of thrones';

  test('initial state should be empty', () {
    expect(cubit.state, const TvSearchState());
  });

  group('search tv shows', () {
    blocTest<TvSearchCubit, TvSearchState>(
      'should emit [Loading, Loaded] when data is gotten successfully',
      build: () {
        when(mockSearchTv.execute(tQuery))
            .thenAnswer((_) async => Right(testTvList));
        return cubit;
      },
      act: (cubit) => cubit.fetchSearchTvShow(tQuery),
      expect: () => [
        const TvSearchState(status: RequestState.Loading),
        TvSearchState(
          status: RequestState.Loaded,
          searchResult: testTvList,
        ),
      ],
      verify: (_) {
        verify(mockSearchTv.execute(tQuery));
      },
    );

    blocTest<TvSearchCubit, TvSearchState>(
      'should emit [Loading, Error] when data fetching fails',
      build: () {
        when(mockSearchTv.execute(tQuery))
            .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
        return cubit;
      },
      act: (cubit) => cubit.fetchSearchTvShow(tQuery),
      expect: () => [
        const TvSearchState(status: RequestState.Loading),
        const TvSearchState(
          status: RequestState.Error,
          message: 'Server Failure',
        ),
      ],
      verify: (_) {
        verify(mockSearchTv.execute(tQuery));
      },
    );

    blocTest<TvSearchCubit, TvSearchState>(
      'should emit the initial state when reset is called',
      build: () {
        when(mockSearchTv.execute(tQuery))
            .thenAnswer((_) async => Right(testTvList));
        return cubit;
      },
      act: (cubit) async {
        await cubit.fetchSearchTvShow(tQuery);
        cubit.resetSearchTvShow();
      },
      expect: () => [
        const TvSearchState(status: RequestState.Loading),
        TvSearchState(
          status: RequestState.Loaded,
          searchResult: testTvList,
        ),
        const TvSearchState(),
      ],
    );
  });
}
