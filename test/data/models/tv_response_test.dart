import 'dart:convert';

import 'package:ditonton/data/models/tv_model.dart';
import 'package:ditonton/data/models/tv_response.dart';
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

  final tTvResponseModel = TvResponse(tvList: <TvModel>[tTvModel]);

  test('should return a valid model from JSON', () {
    final Map<String, dynamic> jsonMap = json.decode(json.encode({
      'results': [
        {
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
        }
      ]
    }));
    final result = TvResponse.fromJson(jsonMap);
    expect(result, tTvResponseModel);
  });

  test('should serialize to JSON and round-trip back to the same model', () {
    final result = tTvResponseModel.toJson();
    final roundTripped =
        TvResponse.fromJson(json.decode(json.encode(result)));
    expect(result, isA<Map<String, dynamic>>());
    expect(roundTripped, tTvResponseModel);
  });
}
