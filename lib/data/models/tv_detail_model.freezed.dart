// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tv_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TvDetailModel {
  bool get adult;
  @JsonKey(name: 'backdrop_path')
  String? get backdropPath;
  @JsonKey(name: 'created_by')
  List<CreatedByModel> get createdBy;
  @JsonKey(name: 'episode_run_time')
  List<int> get episodeRunTime;
  @JsonKey(name: 'first_air_date')
  String? get firstAirDate;
  List<GenreModel> get genres;
  String get homepage;
  int get id;
  @JsonKey(name: 'in_production')
  bool get inProduction;
  List<String> get languages;
  @JsonKey(name: 'last_air_date')
  String? get lastAirDate;
  @JsonKey(name: 'last_episode_to_air')
  LastEpisodeToAirModel? get lastEpisodeToAir;
  String get name;
  @JsonKey(name: 'next_episode_to_air')
  dynamic get nextEpisodeToAir;
  List<NetworkModel> get networks;
  @JsonKey(name: 'number_of_episodes')
  int get numberOfEpisodes;
  @JsonKey(name: 'number_of_seasons')
  int get numberOfSeasons;
  @JsonKey(name: 'origin_country')
  List<String> get originCountry;
  @JsonKey(name: 'original_language')
  String get originalLanguage;
  @JsonKey(name: 'original_name')
  String get originalName;
  String get overview;
  double get popularity;
  @JsonKey(name: 'poster_path')
  String? get posterPath;
  @JsonKey(name: 'production_companies')
  List<NetworkModel> get productionCompanies;
  @JsonKey(name: 'production_countries')
  List<ProductionCountryModel> get productionCountries;
  List<SeasonModel> get seasons;
  @JsonKey(name: 'spoken_languages')
  List<SpokenLanguageModel> get spokenLanguages;
  String get status;
  String get tagline;
  String get type;
  @JsonKey(name: 'vote_average')
  double get voteAverage;
  @JsonKey(name: 'vote_count')
  int get voteCount;

  /// Create a copy of TvDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TvDetailModelCopyWith<TvDetailModel> get copyWith =>
      _$TvDetailModelCopyWithImpl<TvDetailModel>(
          this as TvDetailModel, _$identity);

  /// Serializes this TvDetailModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TvDetailModel &&
            (identical(other.adult, adult) || other.adult == adult) &&
            (identical(other.backdropPath, backdropPath) ||
                other.backdropPath == backdropPath) &&
            const DeepCollectionEquality().equals(other.createdBy, createdBy) &&
            const DeepCollectionEquality()
                .equals(other.episodeRunTime, episodeRunTime) &&
            (identical(other.firstAirDate, firstAirDate) ||
                other.firstAirDate == firstAirDate) &&
            const DeepCollectionEquality().equals(other.genres, genres) &&
            (identical(other.homepage, homepage) ||
                other.homepage == homepage) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.inProduction, inProduction) ||
                other.inProduction == inProduction) &&
            const DeepCollectionEquality().equals(other.languages, languages) &&
            (identical(other.lastAirDate, lastAirDate) ||
                other.lastAirDate == lastAirDate) &&
            (identical(other.lastEpisodeToAir, lastEpisodeToAir) ||
                other.lastEpisodeToAir == lastEpisodeToAir) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality()
                .equals(other.nextEpisodeToAir, nextEpisodeToAir) &&
            const DeepCollectionEquality().equals(other.networks, networks) &&
            (identical(other.numberOfEpisodes, numberOfEpisodes) ||
                other.numberOfEpisodes == numberOfEpisodes) &&
            (identical(other.numberOfSeasons, numberOfSeasons) ||
                other.numberOfSeasons == numberOfSeasons) &&
            const DeepCollectionEquality()
                .equals(other.originCountry, originCountry) &&
            (identical(other.originalLanguage, originalLanguage) ||
                other.originalLanguage == originalLanguage) &&
            (identical(other.originalName, originalName) ||
                other.originalName == originalName) &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            (identical(other.popularity, popularity) ||
                other.popularity == popularity) &&
            (identical(other.posterPath, posterPath) ||
                other.posterPath == posterPath) &&
            const DeepCollectionEquality()
                .equals(other.productionCompanies, productionCompanies) &&
            const DeepCollectionEquality()
                .equals(other.productionCountries, productionCountries) &&
            const DeepCollectionEquality().equals(other.seasons, seasons) &&
            const DeepCollectionEquality()
                .equals(other.spokenLanguages, spokenLanguages) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.tagline, tagline) || other.tagline == tagline) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.voteAverage, voteAverage) ||
                other.voteAverage == voteAverage) &&
            (identical(other.voteCount, voteCount) ||
                other.voteCount == voteCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        adult,
        backdropPath,
        const DeepCollectionEquality().hash(createdBy),
        const DeepCollectionEquality().hash(episodeRunTime),
        firstAirDate,
        const DeepCollectionEquality().hash(genres),
        homepage,
        id,
        inProduction,
        const DeepCollectionEquality().hash(languages),
        lastAirDate,
        lastEpisodeToAir,
        name,
        const DeepCollectionEquality().hash(nextEpisodeToAir),
        const DeepCollectionEquality().hash(networks),
        numberOfEpisodes,
        numberOfSeasons,
        const DeepCollectionEquality().hash(originCountry),
        originalLanguage,
        originalName,
        overview,
        popularity,
        posterPath,
        const DeepCollectionEquality().hash(productionCompanies),
        const DeepCollectionEquality().hash(productionCountries),
        const DeepCollectionEquality().hash(seasons),
        const DeepCollectionEquality().hash(spokenLanguages),
        status,
        tagline,
        type,
        voteAverage,
        voteCount
      ]);

  @override
  String toString() {
    return 'TvDetailModel(adult: $adult, backdropPath: $backdropPath, createdBy: $createdBy, episodeRunTime: $episodeRunTime, firstAirDate: $firstAirDate, genres: $genres, homepage: $homepage, id: $id, inProduction: $inProduction, languages: $languages, lastAirDate: $lastAirDate, lastEpisodeToAir: $lastEpisodeToAir, name: $name, nextEpisodeToAir: $nextEpisodeToAir, networks: $networks, numberOfEpisodes: $numberOfEpisodes, numberOfSeasons: $numberOfSeasons, originCountry: $originCountry, originalLanguage: $originalLanguage, originalName: $originalName, overview: $overview, popularity: $popularity, posterPath: $posterPath, productionCompanies: $productionCompanies, productionCountries: $productionCountries, seasons: $seasons, spokenLanguages: $spokenLanguages, status: $status, tagline: $tagline, type: $type, voteAverage: $voteAverage, voteCount: $voteCount)';
  }
}

/// @nodoc
abstract mixin class $TvDetailModelCopyWith<$Res> {
  factory $TvDetailModelCopyWith(
          TvDetailModel value, $Res Function(TvDetailModel) _then) =
      _$TvDetailModelCopyWithImpl;
  @useResult
  $Res call(
      {bool adult,
      @JsonKey(name: 'backdrop_path') String? backdropPath,
      @JsonKey(name: 'created_by') List<CreatedByModel> createdBy,
      @JsonKey(name: 'episode_run_time') List<int> episodeRunTime,
      @JsonKey(name: 'first_air_date') String? firstAirDate,
      List<GenreModel> genres,
      String homepage,
      int id,
      @JsonKey(name: 'in_production') bool inProduction,
      List<String> languages,
      @JsonKey(name: 'last_air_date') String? lastAirDate,
      @JsonKey(name: 'last_episode_to_air')
      LastEpisodeToAirModel? lastEpisodeToAir,
      String name,
      @JsonKey(name: 'next_episode_to_air') dynamic nextEpisodeToAir,
      List<NetworkModel> networks,
      @JsonKey(name: 'number_of_episodes') int numberOfEpisodes,
      @JsonKey(name: 'number_of_seasons') int numberOfSeasons,
      @JsonKey(name: 'origin_country') List<String> originCountry,
      @JsonKey(name: 'original_language') String originalLanguage,
      @JsonKey(name: 'original_name') String originalName,
      String overview,
      double popularity,
      @JsonKey(name: 'poster_path') String? posterPath,
      @JsonKey(name: 'production_companies')
      List<NetworkModel> productionCompanies,
      @JsonKey(name: 'production_countries')
      List<ProductionCountryModel> productionCountries,
      List<SeasonModel> seasons,
      @JsonKey(name: 'spoken_languages')
      List<SpokenLanguageModel> spokenLanguages,
      String status,
      String tagline,
      String type,
      @JsonKey(name: 'vote_average') double voteAverage,
      @JsonKey(name: 'vote_count') int voteCount});

  $LastEpisodeToAirModelCopyWith<$Res>? get lastEpisodeToAir;
}

/// @nodoc
class _$TvDetailModelCopyWithImpl<$Res>
    implements $TvDetailModelCopyWith<$Res> {
  _$TvDetailModelCopyWithImpl(this._self, this._then);

  final TvDetailModel _self;
  final $Res Function(TvDetailModel) _then;

  /// Create a copy of TvDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? adult = null,
    Object? backdropPath = freezed,
    Object? createdBy = null,
    Object? episodeRunTime = null,
    Object? firstAirDate = freezed,
    Object? genres = null,
    Object? homepage = null,
    Object? id = null,
    Object? inProduction = null,
    Object? languages = null,
    Object? lastAirDate = freezed,
    Object? lastEpisodeToAir = freezed,
    Object? name = null,
    Object? nextEpisodeToAir = freezed,
    Object? networks = null,
    Object? numberOfEpisodes = null,
    Object? numberOfSeasons = null,
    Object? originCountry = null,
    Object? originalLanguage = null,
    Object? originalName = null,
    Object? overview = null,
    Object? popularity = null,
    Object? posterPath = freezed,
    Object? productionCompanies = null,
    Object? productionCountries = null,
    Object? seasons = null,
    Object? spokenLanguages = null,
    Object? status = null,
    Object? tagline = null,
    Object? type = null,
    Object? voteAverage = null,
    Object? voteCount = null,
  }) {
    return _then(_self.copyWith(
      adult: null == adult
          ? _self.adult
          : adult // ignore: cast_nullable_to_non_nullable
              as bool,
      backdropPath: freezed == backdropPath
          ? _self.backdropPath
          : backdropPath // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: null == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as List<CreatedByModel>,
      episodeRunTime: null == episodeRunTime
          ? _self.episodeRunTime
          : episodeRunTime // ignore: cast_nullable_to_non_nullable
              as List<int>,
      firstAirDate: freezed == firstAirDate
          ? _self.firstAirDate
          : firstAirDate // ignore: cast_nullable_to_non_nullable
              as String?,
      genres: null == genres
          ? _self.genres
          : genres // ignore: cast_nullable_to_non_nullable
              as List<GenreModel>,
      homepage: null == homepage
          ? _self.homepage
          : homepage // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      inProduction: null == inProduction
          ? _self.inProduction
          : inProduction // ignore: cast_nullable_to_non_nullable
              as bool,
      languages: null == languages
          ? _self.languages
          : languages // ignore: cast_nullable_to_non_nullable
              as List<String>,
      lastAirDate: freezed == lastAirDate
          ? _self.lastAirDate
          : lastAirDate // ignore: cast_nullable_to_non_nullable
              as String?,
      lastEpisodeToAir: freezed == lastEpisodeToAir
          ? _self.lastEpisodeToAir
          : lastEpisodeToAir // ignore: cast_nullable_to_non_nullable
              as LastEpisodeToAirModel?,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      nextEpisodeToAir: freezed == nextEpisodeToAir
          ? _self.nextEpisodeToAir
          : nextEpisodeToAir // ignore: cast_nullable_to_non_nullable
              as dynamic,
      networks: null == networks
          ? _self.networks
          : networks // ignore: cast_nullable_to_non_nullable
              as List<NetworkModel>,
      numberOfEpisodes: null == numberOfEpisodes
          ? _self.numberOfEpisodes
          : numberOfEpisodes // ignore: cast_nullable_to_non_nullable
              as int,
      numberOfSeasons: null == numberOfSeasons
          ? _self.numberOfSeasons
          : numberOfSeasons // ignore: cast_nullable_to_non_nullable
              as int,
      originCountry: null == originCountry
          ? _self.originCountry
          : originCountry // ignore: cast_nullable_to_non_nullable
              as List<String>,
      originalLanguage: null == originalLanguage
          ? _self.originalLanguage
          : originalLanguage // ignore: cast_nullable_to_non_nullable
              as String,
      originalName: null == originalName
          ? _self.originalName
          : originalName // ignore: cast_nullable_to_non_nullable
              as String,
      overview: null == overview
          ? _self.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as String,
      popularity: null == popularity
          ? _self.popularity
          : popularity // ignore: cast_nullable_to_non_nullable
              as double,
      posterPath: freezed == posterPath
          ? _self.posterPath
          : posterPath // ignore: cast_nullable_to_non_nullable
              as String?,
      productionCompanies: null == productionCompanies
          ? _self.productionCompanies
          : productionCompanies // ignore: cast_nullable_to_non_nullable
              as List<NetworkModel>,
      productionCountries: null == productionCountries
          ? _self.productionCountries
          : productionCountries // ignore: cast_nullable_to_non_nullable
              as List<ProductionCountryModel>,
      seasons: null == seasons
          ? _self.seasons
          : seasons // ignore: cast_nullable_to_non_nullable
              as List<SeasonModel>,
      spokenLanguages: null == spokenLanguages
          ? _self.spokenLanguages
          : spokenLanguages // ignore: cast_nullable_to_non_nullable
              as List<SpokenLanguageModel>,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      tagline: null == tagline
          ? _self.tagline
          : tagline // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      voteAverage: null == voteAverage
          ? _self.voteAverage
          : voteAverage // ignore: cast_nullable_to_non_nullable
              as double,
      voteCount: null == voteCount
          ? _self.voteCount
          : voteCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  /// Create a copy of TvDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LastEpisodeToAirModelCopyWith<$Res>? get lastEpisodeToAir {
    if (_self.lastEpisodeToAir == null) {
      return null;
    }

    return $LastEpisodeToAirModelCopyWith<$Res>(_self.lastEpisodeToAir!,
        (value) {
      return _then(_self.copyWith(lastEpisodeToAir: value));
    });
  }
}

/// Adds pattern-matching-related methods to [TvDetailModel].
extension TvDetailModelPatterns on TvDetailModel {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_TvDetailModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TvDetailModel() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_TvDetailModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TvDetailModel():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_TvDetailModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TvDetailModel() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            bool adult,
            @JsonKey(name: 'backdrop_path') String? backdropPath,
            @JsonKey(name: 'created_by') List<CreatedByModel> createdBy,
            @JsonKey(name: 'episode_run_time') List<int> episodeRunTime,
            @JsonKey(name: 'first_air_date') String? firstAirDate,
            List<GenreModel> genres,
            String homepage,
            int id,
            @JsonKey(name: 'in_production') bool inProduction,
            List<String> languages,
            @JsonKey(name: 'last_air_date') String? lastAirDate,
            @JsonKey(name: 'last_episode_to_air')
            LastEpisodeToAirModel? lastEpisodeToAir,
            String name,
            @JsonKey(name: 'next_episode_to_air') dynamic nextEpisodeToAir,
            List<NetworkModel> networks,
            @JsonKey(name: 'number_of_episodes') int numberOfEpisodes,
            @JsonKey(name: 'number_of_seasons') int numberOfSeasons,
            @JsonKey(name: 'origin_country') List<String> originCountry,
            @JsonKey(name: 'original_language') String originalLanguage,
            @JsonKey(name: 'original_name') String originalName,
            String overview,
            double popularity,
            @JsonKey(name: 'poster_path') String? posterPath,
            @JsonKey(name: 'production_companies')
            List<NetworkModel> productionCompanies,
            @JsonKey(name: 'production_countries')
            List<ProductionCountryModel> productionCountries,
            List<SeasonModel> seasons,
            @JsonKey(name: 'spoken_languages')
            List<SpokenLanguageModel> spokenLanguages,
            String status,
            String tagline,
            String type,
            @JsonKey(name: 'vote_average') double voteAverage,
            @JsonKey(name: 'vote_count') int voteCount)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TvDetailModel() when $default != null:
        return $default(
            _that.adult,
            _that.backdropPath,
            _that.createdBy,
            _that.episodeRunTime,
            _that.firstAirDate,
            _that.genres,
            _that.homepage,
            _that.id,
            _that.inProduction,
            _that.languages,
            _that.lastAirDate,
            _that.lastEpisodeToAir,
            _that.name,
            _that.nextEpisodeToAir,
            _that.networks,
            _that.numberOfEpisodes,
            _that.numberOfSeasons,
            _that.originCountry,
            _that.originalLanguage,
            _that.originalName,
            _that.overview,
            _that.popularity,
            _that.posterPath,
            _that.productionCompanies,
            _that.productionCountries,
            _that.seasons,
            _that.spokenLanguages,
            _that.status,
            _that.tagline,
            _that.type,
            _that.voteAverage,
            _that.voteCount);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            bool adult,
            @JsonKey(name: 'backdrop_path') String? backdropPath,
            @JsonKey(name: 'created_by') List<CreatedByModel> createdBy,
            @JsonKey(name: 'episode_run_time') List<int> episodeRunTime,
            @JsonKey(name: 'first_air_date') String? firstAirDate,
            List<GenreModel> genres,
            String homepage,
            int id,
            @JsonKey(name: 'in_production') bool inProduction,
            List<String> languages,
            @JsonKey(name: 'last_air_date') String? lastAirDate,
            @JsonKey(name: 'last_episode_to_air')
            LastEpisodeToAirModel? lastEpisodeToAir,
            String name,
            @JsonKey(name: 'next_episode_to_air') dynamic nextEpisodeToAir,
            List<NetworkModel> networks,
            @JsonKey(name: 'number_of_episodes') int numberOfEpisodes,
            @JsonKey(name: 'number_of_seasons') int numberOfSeasons,
            @JsonKey(name: 'origin_country') List<String> originCountry,
            @JsonKey(name: 'original_language') String originalLanguage,
            @JsonKey(name: 'original_name') String originalName,
            String overview,
            double popularity,
            @JsonKey(name: 'poster_path') String? posterPath,
            @JsonKey(name: 'production_companies')
            List<NetworkModel> productionCompanies,
            @JsonKey(name: 'production_countries')
            List<ProductionCountryModel> productionCountries,
            List<SeasonModel> seasons,
            @JsonKey(name: 'spoken_languages')
            List<SpokenLanguageModel> spokenLanguages,
            String status,
            String tagline,
            String type,
            @JsonKey(name: 'vote_average') double voteAverage,
            @JsonKey(name: 'vote_count') int voteCount)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TvDetailModel():
        return $default(
            _that.adult,
            _that.backdropPath,
            _that.createdBy,
            _that.episodeRunTime,
            _that.firstAirDate,
            _that.genres,
            _that.homepage,
            _that.id,
            _that.inProduction,
            _that.languages,
            _that.lastAirDate,
            _that.lastEpisodeToAir,
            _that.name,
            _that.nextEpisodeToAir,
            _that.networks,
            _that.numberOfEpisodes,
            _that.numberOfSeasons,
            _that.originCountry,
            _that.originalLanguage,
            _that.originalName,
            _that.overview,
            _that.popularity,
            _that.posterPath,
            _that.productionCompanies,
            _that.productionCountries,
            _that.seasons,
            _that.spokenLanguages,
            _that.status,
            _that.tagline,
            _that.type,
            _that.voteAverage,
            _that.voteCount);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            bool adult,
            @JsonKey(name: 'backdrop_path') String? backdropPath,
            @JsonKey(name: 'created_by') List<CreatedByModel> createdBy,
            @JsonKey(name: 'episode_run_time') List<int> episodeRunTime,
            @JsonKey(name: 'first_air_date') String? firstAirDate,
            List<GenreModel> genres,
            String homepage,
            int id,
            @JsonKey(name: 'in_production') bool inProduction,
            List<String> languages,
            @JsonKey(name: 'last_air_date') String? lastAirDate,
            @JsonKey(name: 'last_episode_to_air')
            LastEpisodeToAirModel? lastEpisodeToAir,
            String name,
            @JsonKey(name: 'next_episode_to_air') dynamic nextEpisodeToAir,
            List<NetworkModel> networks,
            @JsonKey(name: 'number_of_episodes') int numberOfEpisodes,
            @JsonKey(name: 'number_of_seasons') int numberOfSeasons,
            @JsonKey(name: 'origin_country') List<String> originCountry,
            @JsonKey(name: 'original_language') String originalLanguage,
            @JsonKey(name: 'original_name') String originalName,
            String overview,
            double popularity,
            @JsonKey(name: 'poster_path') String? posterPath,
            @JsonKey(name: 'production_companies')
            List<NetworkModel> productionCompanies,
            @JsonKey(name: 'production_countries')
            List<ProductionCountryModel> productionCountries,
            List<SeasonModel> seasons,
            @JsonKey(name: 'spoken_languages')
            List<SpokenLanguageModel> spokenLanguages,
            String status,
            String tagline,
            String type,
            @JsonKey(name: 'vote_average') double voteAverage,
            @JsonKey(name: 'vote_count') int voteCount)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TvDetailModel() when $default != null:
        return $default(
            _that.adult,
            _that.backdropPath,
            _that.createdBy,
            _that.episodeRunTime,
            _that.firstAirDate,
            _that.genres,
            _that.homepage,
            _that.id,
            _that.inProduction,
            _that.languages,
            _that.lastAirDate,
            _that.lastEpisodeToAir,
            _that.name,
            _that.nextEpisodeToAir,
            _that.networks,
            _that.numberOfEpisodes,
            _that.numberOfSeasons,
            _that.originCountry,
            _that.originalLanguage,
            _that.originalName,
            _that.overview,
            _that.popularity,
            _that.posterPath,
            _that.productionCompanies,
            _that.productionCountries,
            _that.seasons,
            _that.spokenLanguages,
            _that.status,
            _that.tagline,
            _that.type,
            _that.voteAverage,
            _that.voteCount);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TvDetailModel extends TvDetailModel {
  const _TvDetailModel(
      {required this.adult,
      @JsonKey(name: 'backdrop_path') this.backdropPath,
      @JsonKey(name: 'created_by')
      required final List<CreatedByModel> createdBy,
      @JsonKey(name: 'episode_run_time')
      required final List<int> episodeRunTime,
      @JsonKey(name: 'first_air_date') this.firstAirDate,
      required final List<GenreModel> genres,
      required this.homepage,
      required this.id,
      @JsonKey(name: 'in_production') required this.inProduction,
      required final List<String> languages,
      @JsonKey(name: 'last_air_date') this.lastAirDate,
      @JsonKey(name: 'last_episode_to_air') this.lastEpisodeToAir,
      required this.name,
      @JsonKey(name: 'next_episode_to_air') this.nextEpisodeToAir,
      required final List<NetworkModel> networks,
      @JsonKey(name: 'number_of_episodes') required this.numberOfEpisodes,
      @JsonKey(name: 'number_of_seasons') required this.numberOfSeasons,
      @JsonKey(name: 'origin_country')
      required final List<String> originCountry,
      @JsonKey(name: 'original_language') required this.originalLanguage,
      @JsonKey(name: 'original_name') required this.originalName,
      required this.overview,
      required this.popularity,
      @JsonKey(name: 'poster_path') this.posterPath,
      @JsonKey(name: 'production_companies')
      required final List<NetworkModel> productionCompanies,
      @JsonKey(name: 'production_countries')
      required final List<ProductionCountryModel> productionCountries,
      required final List<SeasonModel> seasons,
      @JsonKey(name: 'spoken_languages')
      required final List<SpokenLanguageModel> spokenLanguages,
      required this.status,
      required this.tagline,
      required this.type,
      @JsonKey(name: 'vote_average') required this.voteAverage,
      @JsonKey(name: 'vote_count') required this.voteCount})
      : _createdBy = createdBy,
        _episodeRunTime = episodeRunTime,
        _genres = genres,
        _languages = languages,
        _networks = networks,
        _originCountry = originCountry,
        _productionCompanies = productionCompanies,
        _productionCountries = productionCountries,
        _seasons = seasons,
        _spokenLanguages = spokenLanguages,
        super._();
  factory _TvDetailModel.fromJson(Map<String, dynamic> json) =>
      _$TvDetailModelFromJson(json);

  @override
  final bool adult;
  @override
  @JsonKey(name: 'backdrop_path')
  final String? backdropPath;
  final List<CreatedByModel> _createdBy;
  @override
  @JsonKey(name: 'created_by')
  List<CreatedByModel> get createdBy {
    if (_createdBy is EqualUnmodifiableListView) return _createdBy;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_createdBy);
  }

  final List<int> _episodeRunTime;
  @override
  @JsonKey(name: 'episode_run_time')
  List<int> get episodeRunTime {
    if (_episodeRunTime is EqualUnmodifiableListView) return _episodeRunTime;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_episodeRunTime);
  }

  @override
  @JsonKey(name: 'first_air_date')
  final String? firstAirDate;
  final List<GenreModel> _genres;
  @override
  List<GenreModel> get genres {
    if (_genres is EqualUnmodifiableListView) return _genres;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_genres);
  }

  @override
  final String homepage;
  @override
  final int id;
  @override
  @JsonKey(name: 'in_production')
  final bool inProduction;
  final List<String> _languages;
  @override
  List<String> get languages {
    if (_languages is EqualUnmodifiableListView) return _languages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_languages);
  }

  @override
  @JsonKey(name: 'last_air_date')
  final String? lastAirDate;
  @override
  @JsonKey(name: 'last_episode_to_air')
  final LastEpisodeToAirModel? lastEpisodeToAir;
  @override
  final String name;
  @override
  @JsonKey(name: 'next_episode_to_air')
  final dynamic nextEpisodeToAir;
  final List<NetworkModel> _networks;
  @override
  List<NetworkModel> get networks {
    if (_networks is EqualUnmodifiableListView) return _networks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_networks);
  }

  @override
  @JsonKey(name: 'number_of_episodes')
  final int numberOfEpisodes;
  @override
  @JsonKey(name: 'number_of_seasons')
  final int numberOfSeasons;
  final List<String> _originCountry;
  @override
  @JsonKey(name: 'origin_country')
  List<String> get originCountry {
    if (_originCountry is EqualUnmodifiableListView) return _originCountry;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_originCountry);
  }

  @override
  @JsonKey(name: 'original_language')
  final String originalLanguage;
  @override
  @JsonKey(name: 'original_name')
  final String originalName;
  @override
  final String overview;
  @override
  final double popularity;
  @override
  @JsonKey(name: 'poster_path')
  final String? posterPath;
  final List<NetworkModel> _productionCompanies;
  @override
  @JsonKey(name: 'production_companies')
  List<NetworkModel> get productionCompanies {
    if (_productionCompanies is EqualUnmodifiableListView)
      return _productionCompanies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_productionCompanies);
  }

  final List<ProductionCountryModel> _productionCountries;
  @override
  @JsonKey(name: 'production_countries')
  List<ProductionCountryModel> get productionCountries {
    if (_productionCountries is EqualUnmodifiableListView)
      return _productionCountries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_productionCountries);
  }

  final List<SeasonModel> _seasons;
  @override
  List<SeasonModel> get seasons {
    if (_seasons is EqualUnmodifiableListView) return _seasons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_seasons);
  }

  final List<SpokenLanguageModel> _spokenLanguages;
  @override
  @JsonKey(name: 'spoken_languages')
  List<SpokenLanguageModel> get spokenLanguages {
    if (_spokenLanguages is EqualUnmodifiableListView) return _spokenLanguages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_spokenLanguages);
  }

  @override
  final String status;
  @override
  final String tagline;
  @override
  final String type;
  @override
  @JsonKey(name: 'vote_average')
  final double voteAverage;
  @override
  @JsonKey(name: 'vote_count')
  final int voteCount;

  /// Create a copy of TvDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TvDetailModelCopyWith<_TvDetailModel> get copyWith =>
      __$TvDetailModelCopyWithImpl<_TvDetailModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TvDetailModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TvDetailModel &&
            (identical(other.adult, adult) || other.adult == adult) &&
            (identical(other.backdropPath, backdropPath) ||
                other.backdropPath == backdropPath) &&
            const DeepCollectionEquality()
                .equals(other._createdBy, _createdBy) &&
            const DeepCollectionEquality()
                .equals(other._episodeRunTime, _episodeRunTime) &&
            (identical(other.firstAirDate, firstAirDate) ||
                other.firstAirDate == firstAirDate) &&
            const DeepCollectionEquality().equals(other._genres, _genres) &&
            (identical(other.homepage, homepage) ||
                other.homepage == homepage) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.inProduction, inProduction) ||
                other.inProduction == inProduction) &&
            const DeepCollectionEquality()
                .equals(other._languages, _languages) &&
            (identical(other.lastAirDate, lastAirDate) ||
                other.lastAirDate == lastAirDate) &&
            (identical(other.lastEpisodeToAir, lastEpisodeToAir) ||
                other.lastEpisodeToAir == lastEpisodeToAir) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality()
                .equals(other.nextEpisodeToAir, nextEpisodeToAir) &&
            const DeepCollectionEquality().equals(other._networks, _networks) &&
            (identical(other.numberOfEpisodes, numberOfEpisodes) ||
                other.numberOfEpisodes == numberOfEpisodes) &&
            (identical(other.numberOfSeasons, numberOfSeasons) ||
                other.numberOfSeasons == numberOfSeasons) &&
            const DeepCollectionEquality()
                .equals(other._originCountry, _originCountry) &&
            (identical(other.originalLanguage, originalLanguage) ||
                other.originalLanguage == originalLanguage) &&
            (identical(other.originalName, originalName) ||
                other.originalName == originalName) &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            (identical(other.popularity, popularity) ||
                other.popularity == popularity) &&
            (identical(other.posterPath, posterPath) ||
                other.posterPath == posterPath) &&
            const DeepCollectionEquality()
                .equals(other._productionCompanies, _productionCompanies) &&
            const DeepCollectionEquality()
                .equals(other._productionCountries, _productionCountries) &&
            const DeepCollectionEquality().equals(other._seasons, _seasons) &&
            const DeepCollectionEquality()
                .equals(other._spokenLanguages, _spokenLanguages) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.tagline, tagline) || other.tagline == tagline) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.voteAverage, voteAverage) ||
                other.voteAverage == voteAverage) &&
            (identical(other.voteCount, voteCount) ||
                other.voteCount == voteCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        adult,
        backdropPath,
        const DeepCollectionEquality().hash(_createdBy),
        const DeepCollectionEquality().hash(_episodeRunTime),
        firstAirDate,
        const DeepCollectionEquality().hash(_genres),
        homepage,
        id,
        inProduction,
        const DeepCollectionEquality().hash(_languages),
        lastAirDate,
        lastEpisodeToAir,
        name,
        const DeepCollectionEquality().hash(nextEpisodeToAir),
        const DeepCollectionEquality().hash(_networks),
        numberOfEpisodes,
        numberOfSeasons,
        const DeepCollectionEquality().hash(_originCountry),
        originalLanguage,
        originalName,
        overview,
        popularity,
        posterPath,
        const DeepCollectionEquality().hash(_productionCompanies),
        const DeepCollectionEquality().hash(_productionCountries),
        const DeepCollectionEquality().hash(_seasons),
        const DeepCollectionEquality().hash(_spokenLanguages),
        status,
        tagline,
        type,
        voteAverage,
        voteCount
      ]);

  @override
  String toString() {
    return 'TvDetailModel(adult: $adult, backdropPath: $backdropPath, createdBy: $createdBy, episodeRunTime: $episodeRunTime, firstAirDate: $firstAirDate, genres: $genres, homepage: $homepage, id: $id, inProduction: $inProduction, languages: $languages, lastAirDate: $lastAirDate, lastEpisodeToAir: $lastEpisodeToAir, name: $name, nextEpisodeToAir: $nextEpisodeToAir, networks: $networks, numberOfEpisodes: $numberOfEpisodes, numberOfSeasons: $numberOfSeasons, originCountry: $originCountry, originalLanguage: $originalLanguage, originalName: $originalName, overview: $overview, popularity: $popularity, posterPath: $posterPath, productionCompanies: $productionCompanies, productionCountries: $productionCountries, seasons: $seasons, spokenLanguages: $spokenLanguages, status: $status, tagline: $tagline, type: $type, voteAverage: $voteAverage, voteCount: $voteCount)';
  }
}

/// @nodoc
abstract mixin class _$TvDetailModelCopyWith<$Res>
    implements $TvDetailModelCopyWith<$Res> {
  factory _$TvDetailModelCopyWith(
          _TvDetailModel value, $Res Function(_TvDetailModel) _then) =
      __$TvDetailModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool adult,
      @JsonKey(name: 'backdrop_path') String? backdropPath,
      @JsonKey(name: 'created_by') List<CreatedByModel> createdBy,
      @JsonKey(name: 'episode_run_time') List<int> episodeRunTime,
      @JsonKey(name: 'first_air_date') String? firstAirDate,
      List<GenreModel> genres,
      String homepage,
      int id,
      @JsonKey(name: 'in_production') bool inProduction,
      List<String> languages,
      @JsonKey(name: 'last_air_date') String? lastAirDate,
      @JsonKey(name: 'last_episode_to_air')
      LastEpisodeToAirModel? lastEpisodeToAir,
      String name,
      @JsonKey(name: 'next_episode_to_air') dynamic nextEpisodeToAir,
      List<NetworkModel> networks,
      @JsonKey(name: 'number_of_episodes') int numberOfEpisodes,
      @JsonKey(name: 'number_of_seasons') int numberOfSeasons,
      @JsonKey(name: 'origin_country') List<String> originCountry,
      @JsonKey(name: 'original_language') String originalLanguage,
      @JsonKey(name: 'original_name') String originalName,
      String overview,
      double popularity,
      @JsonKey(name: 'poster_path') String? posterPath,
      @JsonKey(name: 'production_companies')
      List<NetworkModel> productionCompanies,
      @JsonKey(name: 'production_countries')
      List<ProductionCountryModel> productionCountries,
      List<SeasonModel> seasons,
      @JsonKey(name: 'spoken_languages')
      List<SpokenLanguageModel> spokenLanguages,
      String status,
      String tagline,
      String type,
      @JsonKey(name: 'vote_average') double voteAverage,
      @JsonKey(name: 'vote_count') int voteCount});

  @override
  $LastEpisodeToAirModelCopyWith<$Res>? get lastEpisodeToAir;
}

/// @nodoc
class __$TvDetailModelCopyWithImpl<$Res>
    implements _$TvDetailModelCopyWith<$Res> {
  __$TvDetailModelCopyWithImpl(this._self, this._then);

  final _TvDetailModel _self;
  final $Res Function(_TvDetailModel) _then;

  /// Create a copy of TvDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? adult = null,
    Object? backdropPath = freezed,
    Object? createdBy = null,
    Object? episodeRunTime = null,
    Object? firstAirDate = freezed,
    Object? genres = null,
    Object? homepage = null,
    Object? id = null,
    Object? inProduction = null,
    Object? languages = null,
    Object? lastAirDate = freezed,
    Object? lastEpisodeToAir = freezed,
    Object? name = null,
    Object? nextEpisodeToAir = freezed,
    Object? networks = null,
    Object? numberOfEpisodes = null,
    Object? numberOfSeasons = null,
    Object? originCountry = null,
    Object? originalLanguage = null,
    Object? originalName = null,
    Object? overview = null,
    Object? popularity = null,
    Object? posterPath = freezed,
    Object? productionCompanies = null,
    Object? productionCountries = null,
    Object? seasons = null,
    Object? spokenLanguages = null,
    Object? status = null,
    Object? tagline = null,
    Object? type = null,
    Object? voteAverage = null,
    Object? voteCount = null,
  }) {
    return _then(_TvDetailModel(
      adult: null == adult
          ? _self.adult
          : adult // ignore: cast_nullable_to_non_nullable
              as bool,
      backdropPath: freezed == backdropPath
          ? _self.backdropPath
          : backdropPath // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: null == createdBy
          ? _self._createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as List<CreatedByModel>,
      episodeRunTime: null == episodeRunTime
          ? _self._episodeRunTime
          : episodeRunTime // ignore: cast_nullable_to_non_nullable
              as List<int>,
      firstAirDate: freezed == firstAirDate
          ? _self.firstAirDate
          : firstAirDate // ignore: cast_nullable_to_non_nullable
              as String?,
      genres: null == genres
          ? _self._genres
          : genres // ignore: cast_nullable_to_non_nullable
              as List<GenreModel>,
      homepage: null == homepage
          ? _self.homepage
          : homepage // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      inProduction: null == inProduction
          ? _self.inProduction
          : inProduction // ignore: cast_nullable_to_non_nullable
              as bool,
      languages: null == languages
          ? _self._languages
          : languages // ignore: cast_nullable_to_non_nullable
              as List<String>,
      lastAirDate: freezed == lastAirDate
          ? _self.lastAirDate
          : lastAirDate // ignore: cast_nullable_to_non_nullable
              as String?,
      lastEpisodeToAir: freezed == lastEpisodeToAir
          ? _self.lastEpisodeToAir
          : lastEpisodeToAir // ignore: cast_nullable_to_non_nullable
              as LastEpisodeToAirModel?,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      nextEpisodeToAir: freezed == nextEpisodeToAir
          ? _self.nextEpisodeToAir
          : nextEpisodeToAir // ignore: cast_nullable_to_non_nullable
              as dynamic,
      networks: null == networks
          ? _self._networks
          : networks // ignore: cast_nullable_to_non_nullable
              as List<NetworkModel>,
      numberOfEpisodes: null == numberOfEpisodes
          ? _self.numberOfEpisodes
          : numberOfEpisodes // ignore: cast_nullable_to_non_nullable
              as int,
      numberOfSeasons: null == numberOfSeasons
          ? _self.numberOfSeasons
          : numberOfSeasons // ignore: cast_nullable_to_non_nullable
              as int,
      originCountry: null == originCountry
          ? _self._originCountry
          : originCountry // ignore: cast_nullable_to_non_nullable
              as List<String>,
      originalLanguage: null == originalLanguage
          ? _self.originalLanguage
          : originalLanguage // ignore: cast_nullable_to_non_nullable
              as String,
      originalName: null == originalName
          ? _self.originalName
          : originalName // ignore: cast_nullable_to_non_nullable
              as String,
      overview: null == overview
          ? _self.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as String,
      popularity: null == popularity
          ? _self.popularity
          : popularity // ignore: cast_nullable_to_non_nullable
              as double,
      posterPath: freezed == posterPath
          ? _self.posterPath
          : posterPath // ignore: cast_nullable_to_non_nullable
              as String?,
      productionCompanies: null == productionCompanies
          ? _self._productionCompanies
          : productionCompanies // ignore: cast_nullable_to_non_nullable
              as List<NetworkModel>,
      productionCountries: null == productionCountries
          ? _self._productionCountries
          : productionCountries // ignore: cast_nullable_to_non_nullable
              as List<ProductionCountryModel>,
      seasons: null == seasons
          ? _self._seasons
          : seasons // ignore: cast_nullable_to_non_nullable
              as List<SeasonModel>,
      spokenLanguages: null == spokenLanguages
          ? _self._spokenLanguages
          : spokenLanguages // ignore: cast_nullable_to_non_nullable
              as List<SpokenLanguageModel>,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      tagline: null == tagline
          ? _self.tagline
          : tagline // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      voteAverage: null == voteAverage
          ? _self.voteAverage
          : voteAverage // ignore: cast_nullable_to_non_nullable
              as double,
      voteCount: null == voteCount
          ? _self.voteCount
          : voteCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  /// Create a copy of TvDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LastEpisodeToAirModelCopyWith<$Res>? get lastEpisodeToAir {
    if (_self.lastEpisodeToAir == null) {
      return null;
    }

    return $LastEpisodeToAirModelCopyWith<$Res>(_self.lastEpisodeToAir!,
        (value) {
      return _then(_self.copyWith(lastEpisodeToAir: value));
    });
  }
}

/// @nodoc
mixin _$CreatedByModel {
  int get id;
  @JsonKey(name: 'credit_id')
  String get creditId;
  String get name;
  int get gender;
  @JsonKey(name: 'profile_path')
  String? get profilePath;

  /// Create a copy of CreatedByModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreatedByModelCopyWith<CreatedByModel> get copyWith =>
      _$CreatedByModelCopyWithImpl<CreatedByModel>(
          this as CreatedByModel, _$identity);

  /// Serializes this CreatedByModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreatedByModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.creditId, creditId) ||
                other.creditId == creditId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.profilePath, profilePath) ||
                other.profilePath == profilePath));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, creditId, name, gender, profilePath);

  @override
  String toString() {
    return 'CreatedByModel(id: $id, creditId: $creditId, name: $name, gender: $gender, profilePath: $profilePath)';
  }
}

/// @nodoc
abstract mixin class $CreatedByModelCopyWith<$Res> {
  factory $CreatedByModelCopyWith(
          CreatedByModel value, $Res Function(CreatedByModel) _then) =
      _$CreatedByModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'credit_id') String creditId,
      String name,
      int gender,
      @JsonKey(name: 'profile_path') String? profilePath});
}

/// @nodoc
class _$CreatedByModelCopyWithImpl<$Res>
    implements $CreatedByModelCopyWith<$Res> {
  _$CreatedByModelCopyWithImpl(this._self, this._then);

  final CreatedByModel _self;
  final $Res Function(CreatedByModel) _then;

  /// Create a copy of CreatedByModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? creditId = null,
    Object? name = null,
    Object? gender = null,
    Object? profilePath = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      creditId: null == creditId
          ? _self.creditId
          : creditId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as int,
      profilePath: freezed == profilePath
          ? _self.profilePath
          : profilePath // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CreatedByModel].
extension CreatedByModelPatterns on CreatedByModel {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_CreatedByModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreatedByModel() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_CreatedByModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreatedByModel():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_CreatedByModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreatedByModel() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            int id,
            @JsonKey(name: 'credit_id') String creditId,
            String name,
            int gender,
            @JsonKey(name: 'profile_path') String? profilePath)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CreatedByModel() when $default != null:
        return $default(_that.id, _that.creditId, _that.name, _that.gender,
            _that.profilePath);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            int id,
            @JsonKey(name: 'credit_id') String creditId,
            String name,
            int gender,
            @JsonKey(name: 'profile_path') String? profilePath)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreatedByModel():
        return $default(_that.id, _that.creditId, _that.name, _that.gender,
            _that.profilePath);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            int id,
            @JsonKey(name: 'credit_id') String creditId,
            String name,
            int gender,
            @JsonKey(name: 'profile_path') String? profilePath)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CreatedByModel() when $default != null:
        return $default(_that.id, _that.creditId, _that.name, _that.gender,
            _that.profilePath);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CreatedByModel extends CreatedByModel {
  const _CreatedByModel(
      {required this.id,
      @JsonKey(name: 'credit_id') required this.creditId,
      required this.name,
      required this.gender,
      @JsonKey(name: 'profile_path') this.profilePath})
      : super._();
  factory _CreatedByModel.fromJson(Map<String, dynamic> json) =>
      _$CreatedByModelFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'credit_id')
  final String creditId;
  @override
  final String name;
  @override
  final int gender;
  @override
  @JsonKey(name: 'profile_path')
  final String? profilePath;

  /// Create a copy of CreatedByModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreatedByModelCopyWith<_CreatedByModel> get copyWith =>
      __$CreatedByModelCopyWithImpl<_CreatedByModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CreatedByModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CreatedByModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.creditId, creditId) ||
                other.creditId == creditId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.profilePath, profilePath) ||
                other.profilePath == profilePath));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, creditId, name, gender, profilePath);

  @override
  String toString() {
    return 'CreatedByModel(id: $id, creditId: $creditId, name: $name, gender: $gender, profilePath: $profilePath)';
  }
}

/// @nodoc
abstract mixin class _$CreatedByModelCopyWith<$Res>
    implements $CreatedByModelCopyWith<$Res> {
  factory _$CreatedByModelCopyWith(
          _CreatedByModel value, $Res Function(_CreatedByModel) _then) =
      __$CreatedByModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'credit_id') String creditId,
      String name,
      int gender,
      @JsonKey(name: 'profile_path') String? profilePath});
}

/// @nodoc
class __$CreatedByModelCopyWithImpl<$Res>
    implements _$CreatedByModelCopyWith<$Res> {
  __$CreatedByModelCopyWithImpl(this._self, this._then);

  final _CreatedByModel _self;
  final $Res Function(_CreatedByModel) _then;

  /// Create a copy of CreatedByModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? creditId = null,
    Object? name = null,
    Object? gender = null,
    Object? profilePath = freezed,
  }) {
    return _then(_CreatedByModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      creditId: null == creditId
          ? _self.creditId
          : creditId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as int,
      profilePath: freezed == profilePath
          ? _self.profilePath
          : profilePath // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$LastEpisodeToAirModel {
  int get id;
  String get name;
  String get overview;
  @JsonKey(name: 'vote_average')
  double get voteAverage;
  @JsonKey(name: 'vote_count')
  int get voteCount;
  @JsonKey(name: 'air_date')
  String get airDate;
  @JsonKey(name: 'episode_number')
  int get episodeNumber;
  @JsonKey(name: 'production_code')
  String get productionCode;
  int? get runtime;
  @JsonKey(name: 'season_number')
  int get seasonNumber;
  @JsonKey(name: 'show_id')
  int get showId;
  @JsonKey(name: 'still_path')
  String? get stillPath;

  /// Create a copy of LastEpisodeToAirModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LastEpisodeToAirModelCopyWith<LastEpisodeToAirModel> get copyWith =>
      _$LastEpisodeToAirModelCopyWithImpl<LastEpisodeToAirModel>(
          this as LastEpisodeToAirModel, _$identity);

  /// Serializes this LastEpisodeToAirModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LastEpisodeToAirModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            (identical(other.voteAverage, voteAverage) ||
                other.voteAverage == voteAverage) &&
            (identical(other.voteCount, voteCount) ||
                other.voteCount == voteCount) &&
            (identical(other.airDate, airDate) || other.airDate == airDate) &&
            (identical(other.episodeNumber, episodeNumber) ||
                other.episodeNumber == episodeNumber) &&
            (identical(other.productionCode, productionCode) ||
                other.productionCode == productionCode) &&
            (identical(other.runtime, runtime) || other.runtime == runtime) &&
            (identical(other.seasonNumber, seasonNumber) ||
                other.seasonNumber == seasonNumber) &&
            (identical(other.showId, showId) || other.showId == showId) &&
            (identical(other.stillPath, stillPath) ||
                other.stillPath == stillPath));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      overview,
      voteAverage,
      voteCount,
      airDate,
      episodeNumber,
      productionCode,
      runtime,
      seasonNumber,
      showId,
      stillPath);

  @override
  String toString() {
    return 'LastEpisodeToAirModel(id: $id, name: $name, overview: $overview, voteAverage: $voteAverage, voteCount: $voteCount, airDate: $airDate, episodeNumber: $episodeNumber, productionCode: $productionCode, runtime: $runtime, seasonNumber: $seasonNumber, showId: $showId, stillPath: $stillPath)';
  }
}

/// @nodoc
abstract mixin class $LastEpisodeToAirModelCopyWith<$Res> {
  factory $LastEpisodeToAirModelCopyWith(LastEpisodeToAirModel value,
          $Res Function(LastEpisodeToAirModel) _then) =
      _$LastEpisodeToAirModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String name,
      String overview,
      @JsonKey(name: 'vote_average') double voteAverage,
      @JsonKey(name: 'vote_count') int voteCount,
      @JsonKey(name: 'air_date') String airDate,
      @JsonKey(name: 'episode_number') int episodeNumber,
      @JsonKey(name: 'production_code') String productionCode,
      int? runtime,
      @JsonKey(name: 'season_number') int seasonNumber,
      @JsonKey(name: 'show_id') int showId,
      @JsonKey(name: 'still_path') String? stillPath});
}

/// @nodoc
class _$LastEpisodeToAirModelCopyWithImpl<$Res>
    implements $LastEpisodeToAirModelCopyWith<$Res> {
  _$LastEpisodeToAirModelCopyWithImpl(this._self, this._then);

  final LastEpisodeToAirModel _self;
  final $Res Function(LastEpisodeToAirModel) _then;

  /// Create a copy of LastEpisodeToAirModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? overview = null,
    Object? voteAverage = null,
    Object? voteCount = null,
    Object? airDate = null,
    Object? episodeNumber = null,
    Object? productionCode = null,
    Object? runtime = freezed,
    Object? seasonNumber = null,
    Object? showId = null,
    Object? stillPath = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      overview: null == overview
          ? _self.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as String,
      voteAverage: null == voteAverage
          ? _self.voteAverage
          : voteAverage // ignore: cast_nullable_to_non_nullable
              as double,
      voteCount: null == voteCount
          ? _self.voteCount
          : voteCount // ignore: cast_nullable_to_non_nullable
              as int,
      airDate: null == airDate
          ? _self.airDate
          : airDate // ignore: cast_nullable_to_non_nullable
              as String,
      episodeNumber: null == episodeNumber
          ? _self.episodeNumber
          : episodeNumber // ignore: cast_nullable_to_non_nullable
              as int,
      productionCode: null == productionCode
          ? _self.productionCode
          : productionCode // ignore: cast_nullable_to_non_nullable
              as String,
      runtime: freezed == runtime
          ? _self.runtime
          : runtime // ignore: cast_nullable_to_non_nullable
              as int?,
      seasonNumber: null == seasonNumber
          ? _self.seasonNumber
          : seasonNumber // ignore: cast_nullable_to_non_nullable
              as int,
      showId: null == showId
          ? _self.showId
          : showId // ignore: cast_nullable_to_non_nullable
              as int,
      stillPath: freezed == stillPath
          ? _self.stillPath
          : stillPath // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [LastEpisodeToAirModel].
extension LastEpisodeToAirModelPatterns on LastEpisodeToAirModel {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_LastEpisodeToAirModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LastEpisodeToAirModel() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_LastEpisodeToAirModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LastEpisodeToAirModel():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_LastEpisodeToAirModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LastEpisodeToAirModel() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            int id,
            String name,
            String overview,
            @JsonKey(name: 'vote_average') double voteAverage,
            @JsonKey(name: 'vote_count') int voteCount,
            @JsonKey(name: 'air_date') String airDate,
            @JsonKey(name: 'episode_number') int episodeNumber,
            @JsonKey(name: 'production_code') String productionCode,
            int? runtime,
            @JsonKey(name: 'season_number') int seasonNumber,
            @JsonKey(name: 'show_id') int showId,
            @JsonKey(name: 'still_path') String? stillPath)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LastEpisodeToAirModel() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.overview,
            _that.voteAverage,
            _that.voteCount,
            _that.airDate,
            _that.episodeNumber,
            _that.productionCode,
            _that.runtime,
            _that.seasonNumber,
            _that.showId,
            _that.stillPath);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            int id,
            String name,
            String overview,
            @JsonKey(name: 'vote_average') double voteAverage,
            @JsonKey(name: 'vote_count') int voteCount,
            @JsonKey(name: 'air_date') String airDate,
            @JsonKey(name: 'episode_number') int episodeNumber,
            @JsonKey(name: 'production_code') String productionCode,
            int? runtime,
            @JsonKey(name: 'season_number') int seasonNumber,
            @JsonKey(name: 'show_id') int showId,
            @JsonKey(name: 'still_path') String? stillPath)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LastEpisodeToAirModel():
        return $default(
            _that.id,
            _that.name,
            _that.overview,
            _that.voteAverage,
            _that.voteCount,
            _that.airDate,
            _that.episodeNumber,
            _that.productionCode,
            _that.runtime,
            _that.seasonNumber,
            _that.showId,
            _that.stillPath);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            int id,
            String name,
            String overview,
            @JsonKey(name: 'vote_average') double voteAverage,
            @JsonKey(name: 'vote_count') int voteCount,
            @JsonKey(name: 'air_date') String airDate,
            @JsonKey(name: 'episode_number') int episodeNumber,
            @JsonKey(name: 'production_code') String productionCode,
            int? runtime,
            @JsonKey(name: 'season_number') int seasonNumber,
            @JsonKey(name: 'show_id') int showId,
            @JsonKey(name: 'still_path') String? stillPath)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LastEpisodeToAirModel() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.overview,
            _that.voteAverage,
            _that.voteCount,
            _that.airDate,
            _that.episodeNumber,
            _that.productionCode,
            _that.runtime,
            _that.seasonNumber,
            _that.showId,
            _that.stillPath);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _LastEpisodeToAirModel extends LastEpisodeToAirModel {
  const _LastEpisodeToAirModel(
      {required this.id,
      required this.name,
      required this.overview,
      @JsonKey(name: 'vote_average') required this.voteAverage,
      @JsonKey(name: 'vote_count') required this.voteCount,
      @JsonKey(name: 'air_date') required this.airDate,
      @JsonKey(name: 'episode_number') required this.episodeNumber,
      @JsonKey(name: 'production_code') required this.productionCode,
      required this.runtime,
      @JsonKey(name: 'season_number') required this.seasonNumber,
      @JsonKey(name: 'show_id') required this.showId,
      @JsonKey(name: 'still_path') this.stillPath})
      : super._();
  factory _LastEpisodeToAirModel.fromJson(Map<String, dynamic> json) =>
      _$LastEpisodeToAirModelFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String overview;
  @override
  @JsonKey(name: 'vote_average')
  final double voteAverage;
  @override
  @JsonKey(name: 'vote_count')
  final int voteCount;
  @override
  @JsonKey(name: 'air_date')
  final String airDate;
  @override
  @JsonKey(name: 'episode_number')
  final int episodeNumber;
  @override
  @JsonKey(name: 'production_code')
  final String productionCode;
  @override
  final int? runtime;
  @override
  @JsonKey(name: 'season_number')
  final int seasonNumber;
  @override
  @JsonKey(name: 'show_id')
  final int showId;
  @override
  @JsonKey(name: 'still_path')
  final String? stillPath;

  /// Create a copy of LastEpisodeToAirModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LastEpisodeToAirModelCopyWith<_LastEpisodeToAirModel> get copyWith =>
      __$LastEpisodeToAirModelCopyWithImpl<_LastEpisodeToAirModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LastEpisodeToAirModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LastEpisodeToAirModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            (identical(other.voteAverage, voteAverage) ||
                other.voteAverage == voteAverage) &&
            (identical(other.voteCount, voteCount) ||
                other.voteCount == voteCount) &&
            (identical(other.airDate, airDate) || other.airDate == airDate) &&
            (identical(other.episodeNumber, episodeNumber) ||
                other.episodeNumber == episodeNumber) &&
            (identical(other.productionCode, productionCode) ||
                other.productionCode == productionCode) &&
            (identical(other.runtime, runtime) || other.runtime == runtime) &&
            (identical(other.seasonNumber, seasonNumber) ||
                other.seasonNumber == seasonNumber) &&
            (identical(other.showId, showId) || other.showId == showId) &&
            (identical(other.stillPath, stillPath) ||
                other.stillPath == stillPath));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      overview,
      voteAverage,
      voteCount,
      airDate,
      episodeNumber,
      productionCode,
      runtime,
      seasonNumber,
      showId,
      stillPath);

  @override
  String toString() {
    return 'LastEpisodeToAirModel(id: $id, name: $name, overview: $overview, voteAverage: $voteAverage, voteCount: $voteCount, airDate: $airDate, episodeNumber: $episodeNumber, productionCode: $productionCode, runtime: $runtime, seasonNumber: $seasonNumber, showId: $showId, stillPath: $stillPath)';
  }
}

/// @nodoc
abstract mixin class _$LastEpisodeToAirModelCopyWith<$Res>
    implements $LastEpisodeToAirModelCopyWith<$Res> {
  factory _$LastEpisodeToAirModelCopyWith(_LastEpisodeToAirModel value,
          $Res Function(_LastEpisodeToAirModel) _then) =
      __$LastEpisodeToAirModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String overview,
      @JsonKey(name: 'vote_average') double voteAverage,
      @JsonKey(name: 'vote_count') int voteCount,
      @JsonKey(name: 'air_date') String airDate,
      @JsonKey(name: 'episode_number') int episodeNumber,
      @JsonKey(name: 'production_code') String productionCode,
      int? runtime,
      @JsonKey(name: 'season_number') int seasonNumber,
      @JsonKey(name: 'show_id') int showId,
      @JsonKey(name: 'still_path') String? stillPath});
}

/// @nodoc
class __$LastEpisodeToAirModelCopyWithImpl<$Res>
    implements _$LastEpisodeToAirModelCopyWith<$Res> {
  __$LastEpisodeToAirModelCopyWithImpl(this._self, this._then);

  final _LastEpisodeToAirModel _self;
  final $Res Function(_LastEpisodeToAirModel) _then;

  /// Create a copy of LastEpisodeToAirModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? overview = null,
    Object? voteAverage = null,
    Object? voteCount = null,
    Object? airDate = null,
    Object? episodeNumber = null,
    Object? productionCode = null,
    Object? runtime = freezed,
    Object? seasonNumber = null,
    Object? showId = null,
    Object? stillPath = freezed,
  }) {
    return _then(_LastEpisodeToAirModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      overview: null == overview
          ? _self.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as String,
      voteAverage: null == voteAverage
          ? _self.voteAverage
          : voteAverage // ignore: cast_nullable_to_non_nullable
              as double,
      voteCount: null == voteCount
          ? _self.voteCount
          : voteCount // ignore: cast_nullable_to_non_nullable
              as int,
      airDate: null == airDate
          ? _self.airDate
          : airDate // ignore: cast_nullable_to_non_nullable
              as String,
      episodeNumber: null == episodeNumber
          ? _self.episodeNumber
          : episodeNumber // ignore: cast_nullable_to_non_nullable
              as int,
      productionCode: null == productionCode
          ? _self.productionCode
          : productionCode // ignore: cast_nullable_to_non_nullable
              as String,
      runtime: freezed == runtime
          ? _self.runtime
          : runtime // ignore: cast_nullable_to_non_nullable
              as int?,
      seasonNumber: null == seasonNumber
          ? _self.seasonNumber
          : seasonNumber // ignore: cast_nullable_to_non_nullable
              as int,
      showId: null == showId
          ? _self.showId
          : showId // ignore: cast_nullable_to_non_nullable
              as int,
      stillPath: freezed == stillPath
          ? _self.stillPath
          : stillPath // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$NetworkModel {
  int get id;
  @JsonKey(name: 'logo_path')
  String? get logoPath;
  String get name;
  @JsonKey(name: 'origin_country')
  String get originCountry;

  /// Create a copy of NetworkModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NetworkModelCopyWith<NetworkModel> get copyWith =>
      _$NetworkModelCopyWithImpl<NetworkModel>(
          this as NetworkModel, _$identity);

  /// Serializes this NetworkModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NetworkModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.logoPath, logoPath) ||
                other.logoPath == logoPath) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.originCountry, originCountry) ||
                other.originCountry == originCountry));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, logoPath, name, originCountry);

  @override
  String toString() {
    return 'NetworkModel(id: $id, logoPath: $logoPath, name: $name, originCountry: $originCountry)';
  }
}

/// @nodoc
abstract mixin class $NetworkModelCopyWith<$Res> {
  factory $NetworkModelCopyWith(
          NetworkModel value, $Res Function(NetworkModel) _then) =
      _$NetworkModelCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'logo_path') String? logoPath,
      String name,
      @JsonKey(name: 'origin_country') String originCountry});
}

/// @nodoc
class _$NetworkModelCopyWithImpl<$Res> implements $NetworkModelCopyWith<$Res> {
  _$NetworkModelCopyWithImpl(this._self, this._then);

  final NetworkModel _self;
  final $Res Function(NetworkModel) _then;

  /// Create a copy of NetworkModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? logoPath = freezed,
    Object? name = null,
    Object? originCountry = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      logoPath: freezed == logoPath
          ? _self.logoPath
          : logoPath // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      originCountry: null == originCountry
          ? _self.originCountry
          : originCountry // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [NetworkModel].
extension NetworkModelPatterns on NetworkModel {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_NetworkModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NetworkModel() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_NetworkModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetworkModel():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_NetworkModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetworkModel() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(int id, @JsonKey(name: 'logo_path') String? logoPath,
            String name, @JsonKey(name: 'origin_country') String originCountry)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _NetworkModel() when $default != null:
        return $default(
            _that.id, _that.logoPath, _that.name, _that.originCountry);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(int id, @JsonKey(name: 'logo_path') String? logoPath,
            String name, @JsonKey(name: 'origin_country') String originCountry)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetworkModel():
        return $default(
            _that.id, _that.logoPath, _that.name, _that.originCountry);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(int id, @JsonKey(name: 'logo_path') String? logoPath,
            String name, @JsonKey(name: 'origin_country') String originCountry)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _NetworkModel() when $default != null:
        return $default(
            _that.id, _that.logoPath, _that.name, _that.originCountry);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _NetworkModel extends NetworkModel {
  const _NetworkModel(
      {required this.id,
      @JsonKey(name: 'logo_path') this.logoPath,
      required this.name,
      @JsonKey(name: 'origin_country') required this.originCountry})
      : super._();
  factory _NetworkModel.fromJson(Map<String, dynamic> json) =>
      _$NetworkModelFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'logo_path')
  final String? logoPath;
  @override
  final String name;
  @override
  @JsonKey(name: 'origin_country')
  final String originCountry;

  /// Create a copy of NetworkModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NetworkModelCopyWith<_NetworkModel> get copyWith =>
      __$NetworkModelCopyWithImpl<_NetworkModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$NetworkModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NetworkModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.logoPath, logoPath) ||
                other.logoPath == logoPath) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.originCountry, originCountry) ||
                other.originCountry == originCountry));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, logoPath, name, originCountry);

  @override
  String toString() {
    return 'NetworkModel(id: $id, logoPath: $logoPath, name: $name, originCountry: $originCountry)';
  }
}

/// @nodoc
abstract mixin class _$NetworkModelCopyWith<$Res>
    implements $NetworkModelCopyWith<$Res> {
  factory _$NetworkModelCopyWith(
          _NetworkModel value, $Res Function(_NetworkModel) _then) =
      __$NetworkModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'logo_path') String? logoPath,
      String name,
      @JsonKey(name: 'origin_country') String originCountry});
}

/// @nodoc
class __$NetworkModelCopyWithImpl<$Res>
    implements _$NetworkModelCopyWith<$Res> {
  __$NetworkModelCopyWithImpl(this._self, this._then);

  final _NetworkModel _self;
  final $Res Function(_NetworkModel) _then;

  /// Create a copy of NetworkModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? logoPath = freezed,
    Object? name = null,
    Object? originCountry = null,
  }) {
    return _then(_NetworkModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      logoPath: freezed == logoPath
          ? _self.logoPath
          : logoPath // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      originCountry: null == originCountry
          ? _self.originCountry
          : originCountry // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$ProductionCountryModel {
  @JsonKey(name: 'iso_3166_1')
  String get iso31661;
  String get name;

  /// Create a copy of ProductionCountryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductionCountryModelCopyWith<ProductionCountryModel> get copyWith =>
      _$ProductionCountryModelCopyWithImpl<ProductionCountryModel>(
          this as ProductionCountryModel, _$identity);

  /// Serializes this ProductionCountryModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProductionCountryModel &&
            (identical(other.iso31661, iso31661) ||
                other.iso31661 == iso31661) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, iso31661, name);

  @override
  String toString() {
    return 'ProductionCountryModel(iso31661: $iso31661, name: $name)';
  }
}

/// @nodoc
abstract mixin class $ProductionCountryModelCopyWith<$Res> {
  factory $ProductionCountryModelCopyWith(ProductionCountryModel value,
          $Res Function(ProductionCountryModel) _then) =
      _$ProductionCountryModelCopyWithImpl;
  @useResult
  $Res call({@JsonKey(name: 'iso_3166_1') String iso31661, String name});
}

/// @nodoc
class _$ProductionCountryModelCopyWithImpl<$Res>
    implements $ProductionCountryModelCopyWith<$Res> {
  _$ProductionCountryModelCopyWithImpl(this._self, this._then);

  final ProductionCountryModel _self;
  final $Res Function(ProductionCountryModel) _then;

  /// Create a copy of ProductionCountryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? iso31661 = null,
    Object? name = null,
  }) {
    return _then(_self.copyWith(
      iso31661: null == iso31661
          ? _self.iso31661
          : iso31661 // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [ProductionCountryModel].
extension ProductionCountryModelPatterns on ProductionCountryModel {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ProductionCountryModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProductionCountryModel() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ProductionCountryModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductionCountryModel():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ProductionCountryModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductionCountryModel() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(@JsonKey(name: 'iso_3166_1') String iso31661, String name)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ProductionCountryModel() when $default != null:
        return $default(_that.iso31661, _that.name);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(@JsonKey(name: 'iso_3166_1') String iso31661, String name)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductionCountryModel():
        return $default(_that.iso31661, _that.name);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            @JsonKey(name: 'iso_3166_1') String iso31661, String name)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ProductionCountryModel() when $default != null:
        return $default(_that.iso31661, _that.name);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ProductionCountryModel extends ProductionCountryModel {
  const _ProductionCountryModel(
      {@JsonKey(name: 'iso_3166_1') required this.iso31661, required this.name})
      : super._();
  factory _ProductionCountryModel.fromJson(Map<String, dynamic> json) =>
      _$ProductionCountryModelFromJson(json);

  @override
  @JsonKey(name: 'iso_3166_1')
  final String iso31661;
  @override
  final String name;

  /// Create a copy of ProductionCountryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProductionCountryModelCopyWith<_ProductionCountryModel> get copyWith =>
      __$ProductionCountryModelCopyWithImpl<_ProductionCountryModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ProductionCountryModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProductionCountryModel &&
            (identical(other.iso31661, iso31661) ||
                other.iso31661 == iso31661) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, iso31661, name);

  @override
  String toString() {
    return 'ProductionCountryModel(iso31661: $iso31661, name: $name)';
  }
}

/// @nodoc
abstract mixin class _$ProductionCountryModelCopyWith<$Res>
    implements $ProductionCountryModelCopyWith<$Res> {
  factory _$ProductionCountryModelCopyWith(_ProductionCountryModel value,
          $Res Function(_ProductionCountryModel) _then) =
      __$ProductionCountryModelCopyWithImpl;
  @override
  @useResult
  $Res call({@JsonKey(name: 'iso_3166_1') String iso31661, String name});
}

/// @nodoc
class __$ProductionCountryModelCopyWithImpl<$Res>
    implements _$ProductionCountryModelCopyWith<$Res> {
  __$ProductionCountryModelCopyWithImpl(this._self, this._then);

  final _ProductionCountryModel _self;
  final $Res Function(_ProductionCountryModel) _then;

  /// Create a copy of ProductionCountryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? iso31661 = null,
    Object? name = null,
  }) {
    return _then(_ProductionCountryModel(
      iso31661: null == iso31661
          ? _self.iso31661
          : iso31661 // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$SeasonModel {
  @JsonKey(name: 'air_date')
  String? get airDate;
  @JsonKey(name: 'episode_count')
  int get episodeCount;
  int get id;
  String get name;
  String get overview;
  @JsonKey(name: 'poster_path')
  String? get posterPath;
  @JsonKey(name: 'season_number')
  int get seasonNumber;
  @JsonKey(name: 'vote_average')
  double get voteAverage;

  /// Create a copy of SeasonModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SeasonModelCopyWith<SeasonModel> get copyWith =>
      _$SeasonModelCopyWithImpl<SeasonModel>(this as SeasonModel, _$identity);

  /// Serializes this SeasonModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SeasonModel &&
            (identical(other.airDate, airDate) || other.airDate == airDate) &&
            (identical(other.episodeCount, episodeCount) ||
                other.episodeCount == episodeCount) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            (identical(other.posterPath, posterPath) ||
                other.posterPath == posterPath) &&
            (identical(other.seasonNumber, seasonNumber) ||
                other.seasonNumber == seasonNumber) &&
            (identical(other.voteAverage, voteAverage) ||
                other.voteAverage == voteAverage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, airDate, episodeCount, id, name,
      overview, posterPath, seasonNumber, voteAverage);

  @override
  String toString() {
    return 'SeasonModel(airDate: $airDate, episodeCount: $episodeCount, id: $id, name: $name, overview: $overview, posterPath: $posterPath, seasonNumber: $seasonNumber, voteAverage: $voteAverage)';
  }
}

/// @nodoc
abstract mixin class $SeasonModelCopyWith<$Res> {
  factory $SeasonModelCopyWith(
          SeasonModel value, $Res Function(SeasonModel) _then) =
      _$SeasonModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'air_date') String? airDate,
      @JsonKey(name: 'episode_count') int episodeCount,
      int id,
      String name,
      String overview,
      @JsonKey(name: 'poster_path') String? posterPath,
      @JsonKey(name: 'season_number') int seasonNumber,
      @JsonKey(name: 'vote_average') double voteAverage});
}

/// @nodoc
class _$SeasonModelCopyWithImpl<$Res> implements $SeasonModelCopyWith<$Res> {
  _$SeasonModelCopyWithImpl(this._self, this._then);

  final SeasonModel _self;
  final $Res Function(SeasonModel) _then;

  /// Create a copy of SeasonModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? airDate = freezed,
    Object? episodeCount = null,
    Object? id = null,
    Object? name = null,
    Object? overview = null,
    Object? posterPath = freezed,
    Object? seasonNumber = null,
    Object? voteAverage = null,
  }) {
    return _then(_self.copyWith(
      airDate: freezed == airDate
          ? _self.airDate
          : airDate // ignore: cast_nullable_to_non_nullable
              as String?,
      episodeCount: null == episodeCount
          ? _self.episodeCount
          : episodeCount // ignore: cast_nullable_to_non_nullable
              as int,
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      overview: null == overview
          ? _self.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as String,
      posterPath: freezed == posterPath
          ? _self.posterPath
          : posterPath // ignore: cast_nullable_to_non_nullable
              as String?,
      seasonNumber: null == seasonNumber
          ? _self.seasonNumber
          : seasonNumber // ignore: cast_nullable_to_non_nullable
              as int,
      voteAverage: null == voteAverage
          ? _self.voteAverage
          : voteAverage // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [SeasonModel].
extension SeasonModelPatterns on SeasonModel {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_SeasonModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SeasonModel() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_SeasonModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SeasonModel():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_SeasonModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SeasonModel() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: 'air_date') String? airDate,
            @JsonKey(name: 'episode_count') int episodeCount,
            int id,
            String name,
            String overview,
            @JsonKey(name: 'poster_path') String? posterPath,
            @JsonKey(name: 'season_number') int seasonNumber,
            @JsonKey(name: 'vote_average') double voteAverage)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SeasonModel() when $default != null:
        return $default(
            _that.airDate,
            _that.episodeCount,
            _that.id,
            _that.name,
            _that.overview,
            _that.posterPath,
            _that.seasonNumber,
            _that.voteAverage);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            @JsonKey(name: 'air_date') String? airDate,
            @JsonKey(name: 'episode_count') int episodeCount,
            int id,
            String name,
            String overview,
            @JsonKey(name: 'poster_path') String? posterPath,
            @JsonKey(name: 'season_number') int seasonNumber,
            @JsonKey(name: 'vote_average') double voteAverage)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SeasonModel():
        return $default(
            _that.airDate,
            _that.episodeCount,
            _that.id,
            _that.name,
            _that.overview,
            _that.posterPath,
            _that.seasonNumber,
            _that.voteAverage);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            @JsonKey(name: 'air_date') String? airDate,
            @JsonKey(name: 'episode_count') int episodeCount,
            int id,
            String name,
            String overview,
            @JsonKey(name: 'poster_path') String? posterPath,
            @JsonKey(name: 'season_number') int seasonNumber,
            @JsonKey(name: 'vote_average') double voteAverage)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SeasonModel() when $default != null:
        return $default(
            _that.airDate,
            _that.episodeCount,
            _that.id,
            _that.name,
            _that.overview,
            _that.posterPath,
            _that.seasonNumber,
            _that.voteAverage);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SeasonModel extends SeasonModel {
  const _SeasonModel(
      {@JsonKey(name: 'air_date') this.airDate,
      @JsonKey(name: 'episode_count') required this.episodeCount,
      required this.id,
      required this.name,
      required this.overview,
      @JsonKey(name: 'poster_path') this.posterPath,
      @JsonKey(name: 'season_number') required this.seasonNumber,
      @JsonKey(name: 'vote_average') required this.voteAverage})
      : super._();
  factory _SeasonModel.fromJson(Map<String, dynamic> json) =>
      _$SeasonModelFromJson(json);

  @override
  @JsonKey(name: 'air_date')
  final String? airDate;
  @override
  @JsonKey(name: 'episode_count')
  final int episodeCount;
  @override
  final int id;
  @override
  final String name;
  @override
  final String overview;
  @override
  @JsonKey(name: 'poster_path')
  final String? posterPath;
  @override
  @JsonKey(name: 'season_number')
  final int seasonNumber;
  @override
  @JsonKey(name: 'vote_average')
  final double voteAverage;

  /// Create a copy of SeasonModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SeasonModelCopyWith<_SeasonModel> get copyWith =>
      __$SeasonModelCopyWithImpl<_SeasonModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SeasonModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SeasonModel &&
            (identical(other.airDate, airDate) || other.airDate == airDate) &&
            (identical(other.episodeCount, episodeCount) ||
                other.episodeCount == episodeCount) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            (identical(other.posterPath, posterPath) ||
                other.posterPath == posterPath) &&
            (identical(other.seasonNumber, seasonNumber) ||
                other.seasonNumber == seasonNumber) &&
            (identical(other.voteAverage, voteAverage) ||
                other.voteAverage == voteAverage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, airDate, episodeCount, id, name,
      overview, posterPath, seasonNumber, voteAverage);

  @override
  String toString() {
    return 'SeasonModel(airDate: $airDate, episodeCount: $episodeCount, id: $id, name: $name, overview: $overview, posterPath: $posterPath, seasonNumber: $seasonNumber, voteAverage: $voteAverage)';
  }
}

/// @nodoc
abstract mixin class _$SeasonModelCopyWith<$Res>
    implements $SeasonModelCopyWith<$Res> {
  factory _$SeasonModelCopyWith(
          _SeasonModel value, $Res Function(_SeasonModel) _then) =
      __$SeasonModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'air_date') String? airDate,
      @JsonKey(name: 'episode_count') int episodeCount,
      int id,
      String name,
      String overview,
      @JsonKey(name: 'poster_path') String? posterPath,
      @JsonKey(name: 'season_number') int seasonNumber,
      @JsonKey(name: 'vote_average') double voteAverage});
}

/// @nodoc
class __$SeasonModelCopyWithImpl<$Res> implements _$SeasonModelCopyWith<$Res> {
  __$SeasonModelCopyWithImpl(this._self, this._then);

  final _SeasonModel _self;
  final $Res Function(_SeasonModel) _then;

  /// Create a copy of SeasonModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? airDate = freezed,
    Object? episodeCount = null,
    Object? id = null,
    Object? name = null,
    Object? overview = null,
    Object? posterPath = freezed,
    Object? seasonNumber = null,
    Object? voteAverage = null,
  }) {
    return _then(_SeasonModel(
      airDate: freezed == airDate
          ? _self.airDate
          : airDate // ignore: cast_nullable_to_non_nullable
              as String?,
      episodeCount: null == episodeCount
          ? _self.episodeCount
          : episodeCount // ignore: cast_nullable_to_non_nullable
              as int,
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      overview: null == overview
          ? _self.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as String,
      posterPath: freezed == posterPath
          ? _self.posterPath
          : posterPath // ignore: cast_nullable_to_non_nullable
              as String?,
      seasonNumber: null == seasonNumber
          ? _self.seasonNumber
          : seasonNumber // ignore: cast_nullable_to_non_nullable
              as int,
      voteAverage: null == voteAverage
          ? _self.voteAverage
          : voteAverage // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
mixin _$SpokenLanguageModel {
  @JsonKey(name: 'english_name')
  String get englishName;
  @JsonKey(name: 'iso_639_1')
  String get iso6391;
  String get name;

  /// Create a copy of SpokenLanguageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SpokenLanguageModelCopyWith<SpokenLanguageModel> get copyWith =>
      _$SpokenLanguageModelCopyWithImpl<SpokenLanguageModel>(
          this as SpokenLanguageModel, _$identity);

  /// Serializes this SpokenLanguageModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SpokenLanguageModel &&
            (identical(other.englishName, englishName) ||
                other.englishName == englishName) &&
            (identical(other.iso6391, iso6391) || other.iso6391 == iso6391) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, englishName, iso6391, name);

  @override
  String toString() {
    return 'SpokenLanguageModel(englishName: $englishName, iso6391: $iso6391, name: $name)';
  }
}

/// @nodoc
abstract mixin class $SpokenLanguageModelCopyWith<$Res> {
  factory $SpokenLanguageModelCopyWith(
          SpokenLanguageModel value, $Res Function(SpokenLanguageModel) _then) =
      _$SpokenLanguageModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'english_name') String englishName,
      @JsonKey(name: 'iso_639_1') String iso6391,
      String name});
}

/// @nodoc
class _$SpokenLanguageModelCopyWithImpl<$Res>
    implements $SpokenLanguageModelCopyWith<$Res> {
  _$SpokenLanguageModelCopyWithImpl(this._self, this._then);

  final SpokenLanguageModel _self;
  final $Res Function(SpokenLanguageModel) _then;

  /// Create a copy of SpokenLanguageModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? englishName = null,
    Object? iso6391 = null,
    Object? name = null,
  }) {
    return _then(_self.copyWith(
      englishName: null == englishName
          ? _self.englishName
          : englishName // ignore: cast_nullable_to_non_nullable
              as String,
      iso6391: null == iso6391
          ? _self.iso6391
          : iso6391 // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [SpokenLanguageModel].
extension SpokenLanguageModelPatterns on SpokenLanguageModel {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_SpokenLanguageModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SpokenLanguageModel() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_SpokenLanguageModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SpokenLanguageModel():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_SpokenLanguageModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SpokenLanguageModel() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(@JsonKey(name: 'english_name') String englishName,
            @JsonKey(name: 'iso_639_1') String iso6391, String name)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SpokenLanguageModel() when $default != null:
        return $default(_that.englishName, _that.iso6391, _that.name);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(@JsonKey(name: 'english_name') String englishName,
            @JsonKey(name: 'iso_639_1') String iso6391, String name)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SpokenLanguageModel():
        return $default(_that.englishName, _that.iso6391, _that.name);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(@JsonKey(name: 'english_name') String englishName,
            @JsonKey(name: 'iso_639_1') String iso6391, String name)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SpokenLanguageModel() when $default != null:
        return $default(_that.englishName, _that.iso6391, _that.name);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SpokenLanguageModel extends SpokenLanguageModel {
  const _SpokenLanguageModel(
      {@JsonKey(name: 'english_name') required this.englishName,
      @JsonKey(name: 'iso_639_1') required this.iso6391,
      required this.name})
      : super._();
  factory _SpokenLanguageModel.fromJson(Map<String, dynamic> json) =>
      _$SpokenLanguageModelFromJson(json);

  @override
  @JsonKey(name: 'english_name')
  final String englishName;
  @override
  @JsonKey(name: 'iso_639_1')
  final String iso6391;
  @override
  final String name;

  /// Create a copy of SpokenLanguageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SpokenLanguageModelCopyWith<_SpokenLanguageModel> get copyWith =>
      __$SpokenLanguageModelCopyWithImpl<_SpokenLanguageModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SpokenLanguageModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SpokenLanguageModel &&
            (identical(other.englishName, englishName) ||
                other.englishName == englishName) &&
            (identical(other.iso6391, iso6391) || other.iso6391 == iso6391) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, englishName, iso6391, name);

  @override
  String toString() {
    return 'SpokenLanguageModel(englishName: $englishName, iso6391: $iso6391, name: $name)';
  }
}

/// @nodoc
abstract mixin class _$SpokenLanguageModelCopyWith<$Res>
    implements $SpokenLanguageModelCopyWith<$Res> {
  factory _$SpokenLanguageModelCopyWith(_SpokenLanguageModel value,
          $Res Function(_SpokenLanguageModel) _then) =
      __$SpokenLanguageModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'english_name') String englishName,
      @JsonKey(name: 'iso_639_1') String iso6391,
      String name});
}

/// @nodoc
class __$SpokenLanguageModelCopyWithImpl<$Res>
    implements _$SpokenLanguageModelCopyWith<$Res> {
  __$SpokenLanguageModelCopyWithImpl(this._self, this._then);

  final _SpokenLanguageModel _self;
  final $Res Function(_SpokenLanguageModel) _then;

  /// Create a copy of SpokenLanguageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? englishName = null,
    Object? iso6391 = null,
    Object? name = null,
  }) {
    return _then(_SpokenLanguageModel(
      englishName: null == englishName
          ? _self.englishName
          : englishName // ignore: cast_nullable_to_non_nullable
              as String,
      iso6391: null == iso6391
          ? _self.iso6391
          : iso6391 // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
