import 'package:ditonton/data/models/genre_model.dart';
import 'package:ditonton/domain/entities/created_by.dart';
import 'package:ditonton/domain/entities/last_episode_to_air.dart';
import 'package:ditonton/domain/entities/network.dart';
import 'package:ditonton/domain/entities/production_country.dart';
import 'package:ditonton/domain/entities/season.dart';
import 'package:ditonton/domain/entities/spoken_language.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'tv_detail_model.freezed.dart';
part 'tv_detail_model.g.dart';

@freezed
abstract class TvDetailModel with _$TvDetailModel {
  const TvDetailModel._();

  const factory TvDetailModel({
    required bool adult,
    @JsonKey(name: 'backdrop_path') String? backdropPath,
    @JsonKey(name: 'created_by') required List<CreatedByModel> createdBy,
    @JsonKey(name: 'episode_run_time') required List<int> episodeRunTime,
    @JsonKey(name: 'first_air_date') String? firstAirDate,
    required List<GenreModel> genres,
    required String homepage,
    required int id,
    @JsonKey(name: 'in_production') required bool inProduction,
    required List<String> languages,
    @JsonKey(name: 'last_air_date') String? lastAirDate,
    @JsonKey(name: 'last_episode_to_air') LastEpisodeToAirModel? lastEpisodeToAir,
    required String name,
    @JsonKey(name: 'next_episode_to_air') dynamic nextEpisodeToAir,
    required List<NetworkModel> networks,
    @JsonKey(name: 'number_of_episodes') required int numberOfEpisodes,
    @JsonKey(name: 'number_of_seasons') required int numberOfSeasons,
    @JsonKey(name: 'origin_country') required List<String> originCountry,
    @JsonKey(name: 'original_language') required String originalLanguage,
    @JsonKey(name: 'original_name') required String originalName,
    required String overview,
    required double popularity,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'production_companies') required List<NetworkModel> productionCompanies,
    @JsonKey(name: 'production_countries') required List<ProductionCountryModel> productionCountries,
    required List<SeasonModel> seasons,
    @JsonKey(name: 'spoken_languages') required List<SpokenLanguageModel> spokenLanguages,
    required String status,
    required String tagline,
    required String type,
    @JsonKey(name: 'vote_average') required double voteAverage,
    @JsonKey(name: 'vote_count') required int voteCount,
  }) = _TvDetailModel;

  factory TvDetailModel.fromJson(Map<String, dynamic> json) =>
      _$TvDetailModelFromJson(json);

  TvDetail toEntity() => TvDetail(
        adult: adult,
        backdropPath: backdropPath ?? '',
        createdBy: createdBy.map((e) => e.toEntity()).toList(),
        episodeRunTime: episodeRunTime,
        firstAirDate: firstAirDate ?? '',
        genres: genres.map((e) => e.toEntity()).toList(),
        homepage: homepage,
        id: id,
        inProduction: inProduction,
        languages: languages,
        lastAirDate: lastAirDate ?? '',
        lastEpisodeToAir: lastEpisodeToAir?.toEntity() ??
            LastEpisodeToAir(
              id: 0,
              name: '',
              overview: '',
              voteAverage: 0,
              voteCount: 0,
              airDate: '',
              episodeNumber: 0,
              productionCode: '',
              runtime: 0,
              seasonNumber: 0,
              showId: 0,
              stillPath: '',
            ),
        name: name,
        nextEpisodeToAir: nextEpisodeToAir,
        networks: networks.map((e) => e.toEntity()).toList(),
        numberOfEpisodes: numberOfEpisodes,
        numberOfSeasons: numberOfSeasons,
        originCountry: originCountry,
        originalLanguage: originalLanguage,
        originalName: originalName,
        overview: overview,
        popularity: popularity,
        posterPath: posterPath ?? '',
        productionCompanies: productionCompanies.map((e) => e.toEntity()).toList(),
        productionCountries: productionCountries.map((e) => e.toEntity()).toList(),
        seasons: seasons.map((e) => e.toEntity()).toList(),
        spokenLanguages: spokenLanguages.map((e) => e.toEntity()).toList(),
        status: status,
        tagline: tagline,
        type: type,
        voteAverage: voteAverage,
        voteCount: voteCount,
      );
}

@freezed
abstract class CreatedByModel with _$CreatedByModel {
  const CreatedByModel._();

  const factory CreatedByModel({
    required int id,
    @JsonKey(name: 'credit_id') required String creditId,
    required String name,
    required int gender,
    @JsonKey(name: 'profile_path') String? profilePath,
  }) = _CreatedByModel;

  factory CreatedByModel.fromJson(Map<String, dynamic> json) =>
      _$CreatedByModelFromJson(json);

  CreatedBy toEntity() => CreatedBy(
        id: id,
        creditId: creditId,
        name: name,
        gender: gender,
        profilePath: profilePath ?? '',
      );
}

@freezed
abstract class LastEpisodeToAirModel with _$LastEpisodeToAirModel {
  const LastEpisodeToAirModel._();

  const factory LastEpisodeToAirModel({
    required int id,
    required String name,
    required String overview,
    @JsonKey(name: 'vote_average') required double voteAverage,
    @JsonKey(name: 'vote_count') required int voteCount,
    @JsonKey(name: 'air_date') required String airDate,
    @JsonKey(name: 'episode_number') required int episodeNumber,
    @JsonKey(name: 'production_code') required String productionCode,
    required int? runtime,
    @JsonKey(name: 'season_number') required int seasonNumber,
    @JsonKey(name: 'show_id') required int showId,
    @JsonKey(name: 'still_path') String? stillPath,
  }) = _LastEpisodeToAirModel;

  factory LastEpisodeToAirModel.fromJson(Map<String, dynamic> json) =>
      _$LastEpisodeToAirModelFromJson(json);

  LastEpisodeToAir toEntity() => LastEpisodeToAir(
        id: id,
        name: name,
        overview: overview,
        voteAverage: voteAverage,
        voteCount: voteCount,
        airDate: airDate,
        episodeNumber: episodeNumber,
        productionCode: productionCode,
        runtime: runtime ?? 0,
        seasonNumber: seasonNumber,
        showId: showId,
        stillPath: stillPath ?? '',
      );
}

@freezed
abstract class NetworkModel with _$NetworkModel {
  const NetworkModel._();

  const factory NetworkModel({
    required int id,
    @JsonKey(name: 'logo_path') String? logoPath,
    required String name,
    @JsonKey(name: 'origin_country') required String originCountry,
  }) = _NetworkModel;

  factory NetworkModel.fromJson(Map<String, dynamic> json) =>
      _$NetworkModelFromJson(json);

  Network toEntity() => Network(
        id: id,
        logoPath: logoPath,
        name: name,
        originCountry: originCountry,
      );
}

@freezed
abstract class ProductionCountryModel with _$ProductionCountryModel {
  const ProductionCountryModel._();

  const factory ProductionCountryModel({
    @JsonKey(name: 'iso_3166_1') required String iso31661,
    required String name,
  }) = _ProductionCountryModel;

  factory ProductionCountryModel.fromJson(Map<String, dynamic> json) =>
      _$ProductionCountryModelFromJson(json);

  ProductionCountry toEntity() => ProductionCountry(
        iso31661: iso31661,
        name: name,
      );
}

@freezed
abstract class SeasonModel with _$SeasonModel {
  const SeasonModel._();

  const factory SeasonModel({
    @JsonKey(name: 'air_date') String? airDate,
    @JsonKey(name: 'episode_count') required int episodeCount,
    required int id,
    required String name,
    required String overview,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'season_number') required int seasonNumber,
    @JsonKey(name: 'vote_average') required double voteAverage,
  }) = _SeasonModel;

  factory SeasonModel.fromJson(Map<String, dynamic> json) =>
      _$SeasonModelFromJson(json);

  Season toEntity() => Season(
        airDate: airDate ?? '',
        episodeCount: episodeCount,
        id: id,
        name: name,
        overview: overview,
        posterPath: posterPath ?? '',
        seasonNumber: seasonNumber,
        voteAverage: voteAverage,
      );
}

@freezed
abstract class SpokenLanguageModel with _$SpokenLanguageModel {
  const SpokenLanguageModel._();

  const factory SpokenLanguageModel({
    @JsonKey(name: 'english_name') required String englishName,
    @JsonKey(name: 'iso_639_1') required String iso6391,
    required String name,
  }) = _SpokenLanguageModel;

  factory SpokenLanguageModel.fromJson(Map<String, dynamic> json) =>
      _$SpokenLanguageModelFromJson(json);

  SpokenLanguage toEntity() => SpokenLanguage(
        englishName: englishName,
        iso6391: iso6391,
        name: name,
      );
}
