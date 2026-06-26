import 'package:ditonton/data/models/movie_table.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dummy_data/dummy_objects.dart';

void main() {
  test('should create a MovieTable from a MovieDetail entity', () {
    final result = MovieTable.fromEntity(testMovieDetail);
    expect(result.id, testMovieDetail.id);
    expect(result.title, testMovieDetail.title);
    expect(result.posterPath, testMovieDetail.posterPath);
    expect(result.overview, testMovieDetail.overview);
  });

  test('should create a MovieTable from a map', () {
    final result = MovieTable.fromMap(testMovieMap);
    expect(result, testMovieTable);
  });

  test('should convert MovieTable to json', () {
    final result = testMovieTable.toJson();
    expect(result, {
      'id': 1,
      'title': 'title',
      'posterPath': 'posterPath',
      'overview': 'overview',
    });
  });

  test('should convert MovieTable to Movie entity', () {
    final result = testMovieTable.toEntity();
    expect(
      result,
      Movie.watchlist(
        id: 1,
        title: 'title',
        posterPath: 'posterPath',
        overview: 'overview',
      ),
    );
  });
}
