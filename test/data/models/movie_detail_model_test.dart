import 'dart:convert';

import 'package:ditonton/data/models/movie_detail_model.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../json_reader.dart';

void main() {
  group('MovieDetailResponse', () {
    test('should parse from JSON correctly', () {
      final Map<String, dynamic> jsonMap =
          json.decode(readJson('dummy_data/movie_detail.json'));
      final result = MovieDetailResponse.fromJson(jsonMap);
      expect(result, isA<MovieDetailResponse>());
      expect(result.id, jsonMap['id']);
      expect(result.title, jsonMap['title']);
    });

    test('should serialize to JSON and round-trip back to the same model', () {
      final Map<String, dynamic> jsonMap =
          json.decode(readJson('dummy_data/movie_detail.json'));
      final model = MovieDetailResponse.fromJson(jsonMap);
      final serialized = model.toJson();
      final roundTripped = MovieDetailResponse.fromJson(serialized);
      expect(serialized, isA<Map<String, dynamic>>());
      expect(roundTripped, model);
    });

    test('should convert MovieDetailResponse to MovieDetail entity', () {
      final Map<String, dynamic> jsonMap =
          json.decode(readJson('dummy_data/movie_detail.json'));
      final model = MovieDetailResponse.fromJson(jsonMap);
      final result = model.toEntity();
      expect(result, isA<MovieDetail>());
      expect(result.id, model.id);
      expect(result.title, model.title);
    });
  });
}
