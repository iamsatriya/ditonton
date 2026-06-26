import 'package:ditonton/data/models/tv_table.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dummy_data/dummy_objects.dart';

void main() {
  test('should create a TvTable from a TvDetail entity', () {
    final result = TvTable.fromEntity(testTvDetail);
    expect(result, testTvTable);
  });

  test('should create a TvTable from a map', () {
    final result = TvTable.fromMap(testTvMap);
    expect(result, testTvTable);
  });

  test('should convert TvTable to json', () {
    final result = testTvTable.toJson();
    expect(result, {
      'id': 1,
      'title': 'title',
      'posterPath': 'posterPath',
      'overview': 'overview',
    });
  });

  test('should convert TvTable to Tv entity', () {
    final result = testTvTable.toEntity();
    expect(
      result,
      Tv(
        id: 1,
        name: 'title',
        posterPath: 'posterPath',
        overview: 'overview',
      ),
    );
  });
}
