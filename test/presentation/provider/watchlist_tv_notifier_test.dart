import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_watchlist_tv.dart';
import 'package:ditonton/presentation/provider/watchlist_tv_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import 'watchlist_tv_notifier_test.mocks.dart';

@GenerateMocks([GetWatchlistTvShow])
void main() {
  late WatchlistTvNotifier provider;
  late MockGetWatchlistTvShow mockGetWatchlistTvShow;
  late int listenerCallCount;

  setUp(() {
    listenerCallCount = 0;
    mockGetWatchlistTvShow = MockGetWatchlistTvShow();
    provider = WatchlistTvNotifier(getWatchlistTvShow: mockGetWatchlistTvShow)
      ..addListener(() {
        listenerCallCount += 1;
      });
  });

  test('should change tv shows data when data is gotten successfully',
      () async {
    when(mockGetWatchlistTvShow.execute())
        .thenAnswer((_) async => Right(testTvList));
    await provider.fetchWatchlistTvShow();
    expect(provider.watchlistState, RequestState.Loaded);
    expect(provider.watchlistTvShow, testTvList);
    expect(listenerCallCount, 2);
  });

  test('should return error when data is unsuccessful', () async {
    when(mockGetWatchlistTvShow.execute())
        .thenAnswer((_) async => Left(DatabaseFailure("Can't get data")));
    await provider.fetchWatchlistTvShow();
    expect(provider.watchlistState, RequestState.Error);
    expect(provider.message, "Can't get data");
  });
}
