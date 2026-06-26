import 'package:ditonton/data/datasources/db/database_helper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../../dummy_data/dummy_objects.dart';

void main() {
  late DatabaseHelper databaseHelper;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() {
    databaseHelper = DatabaseHelper();
  });

  group('Movie watchlist', () {
    test('should insert, read and remove a movie watchlist', () async {
      final insertResult = await databaseHelper.insertWatchlist(testMovieTable);
      expect(insertResult, isNonZero);

      final byId = await databaseHelper.getMovieById(testMovieTable.id);
      expect(byId, isNotNull);
      expect(byId!['title'], testMovieTable.title);

      final list = await databaseHelper.getWatchlistMovies();
      expect(list, isNotEmpty);

      final removeResult =
          await databaseHelper.removeWatchlist(testMovieTable);
      expect(removeResult, isNonZero);

      final afterRemove = await databaseHelper.getMovieById(testMovieTable.id);
      expect(afterRemove, isNull);
    });
  });

  group('Tv watchlist', () {
    test('should insert, read and remove a tv watchlist', () async {
      final insertResult = await databaseHelper.insertWatchlistTv(testTvTable);
      expect(insertResult, isNonZero);

      final byId = await databaseHelper.getTvById(testTvTable.id);
      expect(byId, isNotNull);
      expect(byId!['title'], testTvTable.title);

      final list = await databaseHelper.getWatchlistTvs();
      expect(list, isNotEmpty);

      final removeResult = await databaseHelper.removeWatchlistTv(testTvTable);
      expect(removeResult, isNonZero);

      final afterRemove = await databaseHelper.getTvById(testTvTable.id);
      expect(afterRemove, isNull);
    });
  });
}
