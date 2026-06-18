// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tv_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TvModel {
  @JsonKey(name: 'backdrop_path')
  String? get backdropPath;
  @JsonKey(name: 'first_air_date')
  String? get firstAirDate;
  @JsonKey(name: 'genre_ids')
  List<int> get genreIds;
  int get id;
  String get name;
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
  @JsonKey(name: 'vote_average')
  double get voteAverage;
  @JsonKey(name: 'vote_count')
  int get voteCount;

  /// Create a copy of TvModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TvModelCopyWith<TvModel> get copyWith =>
      _$TvModelCopyWithImpl<TvModel>(this as TvModel, _$identity);

  /// Serializes this TvModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TvModel &&
            (identical(other.backdropPath, backdropPath) ||
                other.backdropPath == backdropPath) &&
            (identical(other.firstAirDate, firstAirDate) ||
                other.firstAirDate == firstAirDate) &&
            const DeepCollectionEquality().equals(other.genreIds, genreIds) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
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
            (identical(other.voteAverage, voteAverage) ||
                other.voteAverage == voteAverage) &&
            (identical(other.voteCount, voteCount) ||
                other.voteCount == voteCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      backdropPath,
      firstAirDate,
      const DeepCollectionEquality().hash(genreIds),
      id,
      name,
      const DeepCollectionEquality().hash(originCountry),
      originalLanguage,
      originalName,
      overview,
      popularity,
      posterPath,
      voteAverage,
      voteCount);

  @override
  String toString() {
    return 'TvModel(backdropPath: $backdropPath, firstAirDate: $firstAirDate, genreIds: $genreIds, id: $id, name: $name, originCountry: $originCountry, originalLanguage: $originalLanguage, originalName: $originalName, overview: $overview, popularity: $popularity, posterPath: $posterPath, voteAverage: $voteAverage, voteCount: $voteCount)';
  }
}

/// @nodoc
abstract mixin class $TvModelCopyWith<$Res> {
  factory $TvModelCopyWith(TvModel value, $Res Function(TvModel) _then) =
      _$TvModelCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'backdrop_path') String? backdropPath,
      @JsonKey(name: 'first_air_date') String? firstAirDate,
      @JsonKey(name: 'genre_ids') List<int> genreIds,
      int id,
      String name,
      @JsonKey(name: 'origin_country') List<String> originCountry,
      @JsonKey(name: 'original_language') String originalLanguage,
      @JsonKey(name: 'original_name') String originalName,
      String overview,
      double popularity,
      @JsonKey(name: 'poster_path') String? posterPath,
      @JsonKey(name: 'vote_average') double voteAverage,
      @JsonKey(name: 'vote_count') int voteCount});
}

/// @nodoc
class _$TvModelCopyWithImpl<$Res> implements $TvModelCopyWith<$Res> {
  _$TvModelCopyWithImpl(this._self, this._then);

  final TvModel _self;
  final $Res Function(TvModel) _then;

  /// Create a copy of TvModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? backdropPath = freezed,
    Object? firstAirDate = freezed,
    Object? genreIds = null,
    Object? id = null,
    Object? name = null,
    Object? originCountry = null,
    Object? originalLanguage = null,
    Object? originalName = null,
    Object? overview = null,
    Object? popularity = null,
    Object? posterPath = freezed,
    Object? voteAverage = null,
    Object? voteCount = null,
  }) {
    return _then(_self.copyWith(
      backdropPath: freezed == backdropPath
          ? _self.backdropPath
          : backdropPath // ignore: cast_nullable_to_non_nullable
              as String?,
      firstAirDate: freezed == firstAirDate
          ? _self.firstAirDate
          : firstAirDate // ignore: cast_nullable_to_non_nullable
              as String?,
      genreIds: null == genreIds
          ? _self.genreIds
          : genreIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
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
}

/// Adds pattern-matching-related methods to [TvModel].
extension TvModelPatterns on TvModel {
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
    TResult Function(_TvModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TvModel() when $default != null:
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
    TResult Function(_TvModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TvModel():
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
    TResult? Function(_TvModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TvModel() when $default != null:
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
            @JsonKey(name: 'backdrop_path') String? backdropPath,
            @JsonKey(name: 'first_air_date') String? firstAirDate,
            @JsonKey(name: 'genre_ids') List<int> genreIds,
            int id,
            String name,
            @JsonKey(name: 'origin_country') List<String> originCountry,
            @JsonKey(name: 'original_language') String originalLanguage,
            @JsonKey(name: 'original_name') String originalName,
            String overview,
            double popularity,
            @JsonKey(name: 'poster_path') String? posterPath,
            @JsonKey(name: 'vote_average') double voteAverage,
            @JsonKey(name: 'vote_count') int voteCount)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TvModel() when $default != null:
        return $default(
            _that.backdropPath,
            _that.firstAirDate,
            _that.genreIds,
            _that.id,
            _that.name,
            _that.originCountry,
            _that.originalLanguage,
            _that.originalName,
            _that.overview,
            _that.popularity,
            _that.posterPath,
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
            @JsonKey(name: 'backdrop_path') String? backdropPath,
            @JsonKey(name: 'first_air_date') String? firstAirDate,
            @JsonKey(name: 'genre_ids') List<int> genreIds,
            int id,
            String name,
            @JsonKey(name: 'origin_country') List<String> originCountry,
            @JsonKey(name: 'original_language') String originalLanguage,
            @JsonKey(name: 'original_name') String originalName,
            String overview,
            double popularity,
            @JsonKey(name: 'poster_path') String? posterPath,
            @JsonKey(name: 'vote_average') double voteAverage,
            @JsonKey(name: 'vote_count') int voteCount)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TvModel():
        return $default(
            _that.backdropPath,
            _that.firstAirDate,
            _that.genreIds,
            _that.id,
            _that.name,
            _that.originCountry,
            _that.originalLanguage,
            _that.originalName,
            _that.overview,
            _that.popularity,
            _that.posterPath,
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
            @JsonKey(name: 'backdrop_path') String? backdropPath,
            @JsonKey(name: 'first_air_date') String? firstAirDate,
            @JsonKey(name: 'genre_ids') List<int> genreIds,
            int id,
            String name,
            @JsonKey(name: 'origin_country') List<String> originCountry,
            @JsonKey(name: 'original_language') String originalLanguage,
            @JsonKey(name: 'original_name') String originalName,
            String overview,
            double popularity,
            @JsonKey(name: 'poster_path') String? posterPath,
            @JsonKey(name: 'vote_average') double voteAverage,
            @JsonKey(name: 'vote_count') int voteCount)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TvModel() when $default != null:
        return $default(
            _that.backdropPath,
            _that.firstAirDate,
            _that.genreIds,
            _that.id,
            _that.name,
            _that.originCountry,
            _that.originalLanguage,
            _that.originalName,
            _that.overview,
            _that.popularity,
            _that.posterPath,
            _that.voteAverage,
            _that.voteCount);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TvModel extends TvModel {
  const _TvModel(
      {@JsonKey(name: 'backdrop_path') this.backdropPath,
      @JsonKey(name: 'first_air_date') this.firstAirDate,
      @JsonKey(name: 'genre_ids') required final List<int> genreIds,
      required this.id,
      required this.name,
      @JsonKey(name: 'origin_country')
      required final List<String> originCountry,
      @JsonKey(name: 'original_language') required this.originalLanguage,
      @JsonKey(name: 'original_name') required this.originalName,
      required this.overview,
      required this.popularity,
      @JsonKey(name: 'poster_path') this.posterPath,
      @JsonKey(name: 'vote_average') required this.voteAverage,
      @JsonKey(name: 'vote_count') required this.voteCount})
      : _genreIds = genreIds,
        _originCountry = originCountry,
        super._();
  factory _TvModel.fromJson(Map<String, dynamic> json) =>
      _$TvModelFromJson(json);

  @override
  @JsonKey(name: 'backdrop_path')
  final String? backdropPath;
  @override
  @JsonKey(name: 'first_air_date')
  final String? firstAirDate;
  final List<int> _genreIds;
  @override
  @JsonKey(name: 'genre_ids')
  List<int> get genreIds {
    if (_genreIds is EqualUnmodifiableListView) return _genreIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_genreIds);
  }

  @override
  final int id;
  @override
  final String name;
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
  @override
  @JsonKey(name: 'vote_average')
  final double voteAverage;
  @override
  @JsonKey(name: 'vote_count')
  final int voteCount;

  /// Create a copy of TvModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TvModelCopyWith<_TvModel> get copyWith =>
      __$TvModelCopyWithImpl<_TvModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TvModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TvModel &&
            (identical(other.backdropPath, backdropPath) ||
                other.backdropPath == backdropPath) &&
            (identical(other.firstAirDate, firstAirDate) ||
                other.firstAirDate == firstAirDate) &&
            const DeepCollectionEquality().equals(other._genreIds, _genreIds) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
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
            (identical(other.voteAverage, voteAverage) ||
                other.voteAverage == voteAverage) &&
            (identical(other.voteCount, voteCount) ||
                other.voteCount == voteCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      backdropPath,
      firstAirDate,
      const DeepCollectionEquality().hash(_genreIds),
      id,
      name,
      const DeepCollectionEquality().hash(_originCountry),
      originalLanguage,
      originalName,
      overview,
      popularity,
      posterPath,
      voteAverage,
      voteCount);

  @override
  String toString() {
    return 'TvModel(backdropPath: $backdropPath, firstAirDate: $firstAirDate, genreIds: $genreIds, id: $id, name: $name, originCountry: $originCountry, originalLanguage: $originalLanguage, originalName: $originalName, overview: $overview, popularity: $popularity, posterPath: $posterPath, voteAverage: $voteAverage, voteCount: $voteCount)';
  }
}

/// @nodoc
abstract mixin class _$TvModelCopyWith<$Res> implements $TvModelCopyWith<$Res> {
  factory _$TvModelCopyWith(_TvModel value, $Res Function(_TvModel) _then) =
      __$TvModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'backdrop_path') String? backdropPath,
      @JsonKey(name: 'first_air_date') String? firstAirDate,
      @JsonKey(name: 'genre_ids') List<int> genreIds,
      int id,
      String name,
      @JsonKey(name: 'origin_country') List<String> originCountry,
      @JsonKey(name: 'original_language') String originalLanguage,
      @JsonKey(name: 'original_name') String originalName,
      String overview,
      double popularity,
      @JsonKey(name: 'poster_path') String? posterPath,
      @JsonKey(name: 'vote_average') double voteAverage,
      @JsonKey(name: 'vote_count') int voteCount});
}

/// @nodoc
class __$TvModelCopyWithImpl<$Res> implements _$TvModelCopyWith<$Res> {
  __$TvModelCopyWithImpl(this._self, this._then);

  final _TvModel _self;
  final $Res Function(_TvModel) _then;

  /// Create a copy of TvModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? backdropPath = freezed,
    Object? firstAirDate = freezed,
    Object? genreIds = null,
    Object? id = null,
    Object? name = null,
    Object? originCountry = null,
    Object? originalLanguage = null,
    Object? originalName = null,
    Object? overview = null,
    Object? popularity = null,
    Object? posterPath = freezed,
    Object? voteAverage = null,
    Object? voteCount = null,
  }) {
    return _then(_TvModel(
      backdropPath: freezed == backdropPath
          ? _self.backdropPath
          : backdropPath // ignore: cast_nullable_to_non_nullable
              as String?,
      firstAirDate: freezed == firstAirDate
          ? _self.firstAirDate
          : firstAirDate // ignore: cast_nullable_to_non_nullable
              as String?,
      genreIds: null == genreIds
          ? _self._genreIds
          : genreIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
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
}

// dart format on
