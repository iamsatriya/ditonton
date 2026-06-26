import 'package:ditonton/data/models/genre_model.dart';
import 'package:ditonton/domain/entities/genre.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final tGenreModel = GenreModel(id: 1, name: 'Action');

  final tGenreJson = {'id': 1, 'name': 'Action'};

  test('should be parsed from JSON correctly', () {
    final result = GenreModel.fromJson(tGenreJson);
    expect(result, tGenreModel);
  });

  test('should convert GenreModel to json', () {
    final result = tGenreModel.toJson();
    expect(result, tGenreJson);
  });

  test('should convert GenreModel to Genre entity', () {
    final result = tGenreModel.toEntity();
    expect(result, Genre(id: 1, name: 'Action'));
  });
}
