import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/search_tv.dart';
import 'package:ditonton/presentation/provider/tv_search_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'tv_search_notifier_test.mocks.dart';

@GenerateMocks([SearchTv])
void main() {
  late TvSearchNotifier provider;
  late MockSearchTv mockSearchTv;
  late int listenerCallCount;

  setUp(() {
    listenerCallCount = 0;
    mockSearchTv = MockSearchTv();
    provider = TvSearchNotifier(searchTv: mockSearchTv)
      ..addListener(() {
        listenerCallCount += 1;
      });
  });

  final tTv = Tv(
    id: 1,
    name: 'name',
    overview: 'overview',
    posterPath: '/posterPath.jpg',
  );
  final tTvList = <Tv>[tTv];
  final tQuery = 'game of thrones';

  group('search tv shows', () {
    test('should change state to loading when usecase is called', () async {
      when(mockSearchTv.execute(tQuery))
          .thenAnswer((_) async => Right(tTvList));
      provider.fetchSearchTvShow(tQuery);
      expect(provider.tvSearchState, RequestState.Loading);
    });

    test('should change search result data when data is gotten successfully',
        () async {
      when(mockSearchTv.execute(tQuery))
          .thenAnswer((_) async => Right(tTvList));
      await provider.fetchSearchTvShow(tQuery);
      expect(provider.tvSearchState, RequestState.Loaded);
      expect(provider.searchResult, tTvList);
      expect(listenerCallCount, 2);
    });

    test('should return error when data is unsuccessful', () async {
      when(mockSearchTv.execute(tQuery))
          .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
      await provider.fetchSearchTvShow(tQuery);
      expect(provider.tvSearchState, RequestState.Error);
      expect(provider.message, 'Server Failure');
      expect(listenerCallCount, 2);
    });

    test('should reset search result when reset is called', () async {
      when(mockSearchTv.execute(tQuery))
          .thenAnswer((_) async => Right(tTvList));
      await provider.fetchSearchTvShow(tQuery);
      await provider.resetSearchTvShow();
      expect(provider.tvSearchState, RequestState.Empty);
      expect(provider.searchResult, isEmpty);
      expect(provider.message, '');
    });
  });
}
