import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:ditonton/common/exception.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/data/models/tv_detail_model.dart';
import 'package:ditonton/data/models/tv_model.dart';
import 'package:ditonton/data/repositories/tv_show_repository_impl.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/test_helper.mocks.dart';
import '../../json_reader.dart';

void main() {
  late TvShowRepositoryImpl repository;
  late MockTvShowRemoteDataSource mockRemoteDataSource;
  late MockTvShowLocalDataSource mockLocalDataSource;

  setUp(() {
    mockRemoteDataSource = MockTvShowRemoteDataSource();
    mockLocalDataSource = MockTvShowLocalDataSource();
    repository = TvShowRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      localDataSource: mockLocalDataSource,
    );
  });

  final tTvModel = TvModel(
    backdropPath: '/path.jpg',
    firstAirDate: '2021-01-01',
    genreIds: [1, 2],
    id: 1,
    name: 'name',
    originCountry: ['US'],
    originalLanguage: 'en',
    originalName: 'originalName',
    overview: 'overview',
    popularity: 1.0,
    posterPath: '/posterPath.jpg',
    voteAverage: 1.0,
    voteCount: 1,
  );

  final tTv = Tv(
    backdropPath: '/path.jpg',
    firstAirDate: '2021-01-01',
    genreIds: [1, 2],
    id: 1,
    name: 'name',
    originCountry: ['US'],
    originalLanguage: 'en',
    originalName: 'originalName',
    overview: 'overview',
    popularity: 1.0,
    posterPath: '/posterPath.jpg',
    voteAverage: 1.0,
    voteCount: 1,
  );

  final tTvModelList = <TvModel>[tTvModel];
  final tTvList = <Tv>[tTv];

  group('Now Playing Tv Shows', () {
    test('should return remote data when the call to remote source is success',
        () async {
      when(mockRemoteDataSource.getNowPlayingTvShow())
          .thenAnswer((_) async => tTvModelList);
      final result = await repository.getNowPlayingTvShow();
      verify(mockRemoteDataSource.getNowPlayingTvShow());
      final resultList = result.getOrElse(() => []);
      expect(resultList, tTvList);
    });

    test('should return server failure when the call to remote source fails',
        () async {
      when(mockRemoteDataSource.getNowPlayingTvShow())
          .thenThrow(ServerException());
      final result = await repository.getNowPlayingTvShow();
      verify(mockRemoteDataSource.getNowPlayingTvShow());
      expect(result, equals(Left(ServerFailure(''))));
    });

    test('should return connection failure when device is offline', () async {
      when(mockRemoteDataSource.getNowPlayingTvShow())
          .thenThrow(SocketException('Failed to connect to the network'));
      final result = await repository.getNowPlayingTvShow();
      verify(mockRemoteDataSource.getNowPlayingTvShow());
      expect(result,
          equals(Left(ConnectionFailure('Failed to connect to the network'))));
    });
  });

  group('Popular Tv Shows', () {
    test('should return tv list when call to data source is success', () async {
      when(mockRemoteDataSource.getPopularTvShow())
          .thenAnswer((_) async => tTvModelList);
      final result = await repository.getPopularTvShow();
      final resultList = result.getOrElse(() => []);
      expect(resultList, tTvList);
    });

    test('should return server failure when call to data source fails',
        () async {
      when(mockRemoteDataSource.getPopularTvShow()).thenThrow(ServerException());
      final result = await repository.getPopularTvShow();
      expect(result, Left(ServerFailure('')));
    });

    test('should return connection failure when device is offline', () async {
      when(mockRemoteDataSource.getPopularTvShow())
          .thenThrow(SocketException('Failed to connect to the network'));
      final result = await repository.getPopularTvShow();
      expect(
          result, Left(ConnectionFailure('Failed to connect to the network')));
    });
  });

  group('Top Rated Tv Shows', () {
    test('should return tv list when call to data source is success', () async {
      when(mockRemoteDataSource.getTopRatedTvShow())
          .thenAnswer((_) async => tTvModelList);
      final result = await repository.getTopRatedTvShow();
      final resultList = result.getOrElse(() => []);
      expect(resultList, tTvList);
    });

    test('should return server failure when call to data source fails',
        () async {
      when(mockRemoteDataSource.getTopRatedTvShow())
          .thenThrow(ServerException());
      final result = await repository.getTopRatedTvShow();
      expect(result, Left(ServerFailure('')));
    });

    test('should return connection failure when device is offline', () async {
      when(mockRemoteDataSource.getTopRatedTvShow())
          .thenThrow(SocketException('Failed to connect to the network'));
      final result = await repository.getTopRatedTvShow();
      expect(
          result, Left(ConnectionFailure('Failed to connect to the network')));
    });
  });

  group('Get Tv Show Detail', () {
    final tId = 1;
    final tTvDetailModel = TvDetailModel.fromJson(
        json.decode(readJson('dummy_data/tv_detail.json')));

    test('should return tv detail when the call to remote source is success',
        () async {
      when(mockRemoteDataSource.getTvShowDetail(tId))
          .thenAnswer((_) async => tTvDetailModel);
      final result = await repository.getDetailTvShow(tId);
      verify(mockRemoteDataSource.getTvShowDetail(tId));
      expect(result, equals(Right(tTvDetailModel.toEntity())));
    });

    test('should return server failure when the call to remote source fails',
        () async {
      when(mockRemoteDataSource.getTvShowDetail(tId))
          .thenThrow(ServerException());
      final result = await repository.getDetailTvShow(tId);
      verify(mockRemoteDataSource.getTvShowDetail(tId));
      expect(result, equals(Left(ServerFailure(''))));
    });

    test('should return connection failure when device is offline', () async {
      when(mockRemoteDataSource.getTvShowDetail(tId))
          .thenThrow(SocketException('Failed to connect to the network'));
      final result = await repository.getDetailTvShow(tId);
      verify(mockRemoteDataSource.getTvShowDetail(tId));
      expect(result,
          equals(Left(ConnectionFailure('Failed to connect to the network'))));
    });
  });

  group('Get Tv Recommendations', () {
    final tId = 1;

    test('should return data (tv list) when the call is successful', () async {
      when(mockRemoteDataSource.getRecommendationTvShow(tId))
          .thenAnswer((_) async => tTvModelList);
      final result = await repository.getRecommendationTvShow(tId);
      verify(mockRemoteDataSource.getRecommendationTvShow(tId));
      final resultList = result.getOrElse(() => []);
      expect(resultList, equals(tTvList));
    });

    test('should return server failure when call to remote source fails',
        () async {
      when(mockRemoteDataSource.getRecommendationTvShow(tId))
          .thenThrow(ServerException());
      final result = await repository.getRecommendationTvShow(tId);
      verify(mockRemoteDataSource.getRecommendationTvShow(tId));
      expect(result, equals(Left(ServerFailure(''))));
    });

    test('should return connection failure when device is offline', () async {
      when(mockRemoteDataSource.getRecommendationTvShow(tId))
          .thenThrow(SocketException('Failed to connect to the network'));
      final result = await repository.getRecommendationTvShow(tId);
      verify(mockRemoteDataSource.getRecommendationTvShow(tId));
      expect(result,
          equals(Left(ConnectionFailure('Failed to connect to the network'))));
    });
  });

  group('Search Tv Shows', () {
    final tQuery = 'game of thrones';

    test('should return tv list when call to data source is success', () async {
      when(mockRemoteDataSource.searchTvShow(tQuery))
          .thenAnswer((_) async => tTvModelList);
      final result = await repository.searchTvShow(tQuery);
      final resultList = result.getOrElse(() => []);
      expect(resultList, tTvList);
    });

    test('should return server failure when call to data source fails',
        () async {
      when(mockRemoteDataSource.searchTvShow(tQuery))
          .thenThrow(ServerException());
      final result = await repository.searchTvShow(tQuery);
      expect(result, Left(ServerFailure('')));
    });

    test('should return connection failure when device is offline', () async {
      when(mockRemoteDataSource.searchTvShow(tQuery))
          .thenThrow(SocketException('Failed to connect to the network'));
      final result = await repository.searchTvShow(tQuery);
      expect(
          result, Left(ConnectionFailure('Failed to connect to the network')));
    });
  });

  group('save watchlist', () {
    test('should return success message when saving successful', () async {
      when(mockLocalDataSource.insertWatchlist(testTvTable))
          .thenAnswer((_) async => 'Added to Watchlist');
      final result = await repository.saveWatchlist(testTvDetail);
      expect(result, Right('Added to Watchlist'));
    });

    test('should return DatabaseFailure when saving unsuccessful', () async {
      when(mockLocalDataSource.insertWatchlist(testTvTable))
          .thenThrow(DatabaseException('Failed to add watchlist'));
      final result = await repository.saveWatchlist(testTvDetail);
      expect(result, Left(DatabaseFailure('Failed to add watchlist')));
    });
  });

  group('remove watchlist', () {
    test('should return success message when remove successful', () async {
      when(mockLocalDataSource.removeWatchlist(testTvTable))
          .thenAnswer((_) async => 'Removed from Watchlist');
      final result = await repository.removeWatchlist(testTvDetail);
      expect(result, Right('Removed from Watchlist'));
    });

    test('should return DatabaseFailure when remove unsuccessful', () async {
      when(mockLocalDataSource.removeWatchlist(testTvTable))
          .thenThrow(DatabaseException('Failed to remove watchlist'));
      final result = await repository.removeWatchlist(testTvDetail);
      expect(result, Left(DatabaseFailure('Failed to remove watchlist')));
    });
  });

  group('get watchlist status', () {
    test('should return watch status whether data is found', () async {
      final tId = 1;
      when(mockLocalDataSource.getTvById(tId)).thenAnswer((_) async => null);
      final result = await repository.isAddedToWatchlist(tId);
      expect(result, false);
    });
  });

  group('get watchlist tv shows', () {
    test('should return list of Tv', () async {
      when(mockLocalDataSource.getWatchlistTvs())
          .thenAnswer((_) async => [testTvTable]);
      final result = await repository.getWatchlistTvShow();
      final resultList = result.getOrElse(() => []);
      expect(resultList, [testWatchlistTv]);
    });
  });
}
