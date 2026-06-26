import 'package:ditonton/data/models/tv_model.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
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

  final tTvJson = {
    'backdrop_path': '/path.jpg',
    'first_air_date': '2021-01-01',
    'genre_ids': [1, 2],
    'id': 1,
    'name': 'name',
    'origin_country': ['US'],
    'original_language': 'en',
    'original_name': 'originalName',
    'overview': 'overview',
    'popularity': 1.0,
    'poster_path': '/posterPath.jpg',
    'vote_average': 1.0,
    'vote_count': 1,
  };

  test('should be a parsed from JSON correctly', () {
    final result = TvModel.fromJson(tTvJson);
    expect(result, tTvModel);
  });

  test('should convert TvModel to Tv entity correctly', () {
    final result = tTvModel.toEntity();
    expect(result, tTv);
  });

  test('should convert TvModel to json correctly', () {
    final result = tTvModel.toJson();
    expect(result, tTvJson);
  });
}
