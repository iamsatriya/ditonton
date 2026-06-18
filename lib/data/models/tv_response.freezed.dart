// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tv_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TvResponse {
  @JsonKey(name: 'results')
  List<TvModel> get tvList;

  /// Create a copy of TvResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TvResponseCopyWith<TvResponse> get copyWith =>
      _$TvResponseCopyWithImpl<TvResponse>(this as TvResponse, _$identity);

  /// Serializes this TvResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TvResponse &&
            const DeepCollectionEquality().equals(other.tvList, tvList));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(tvList));

  @override
  String toString() {
    return 'TvResponse(tvList: $tvList)';
  }
}

/// @nodoc
abstract mixin class $TvResponseCopyWith<$Res> {
  factory $TvResponseCopyWith(
          TvResponse value, $Res Function(TvResponse) _then) =
      _$TvResponseCopyWithImpl;
  @useResult
  $Res call({@JsonKey(name: 'results') List<TvModel> tvList});
}

/// @nodoc
class _$TvResponseCopyWithImpl<$Res> implements $TvResponseCopyWith<$Res> {
  _$TvResponseCopyWithImpl(this._self, this._then);

  final TvResponse _self;
  final $Res Function(TvResponse) _then;

  /// Create a copy of TvResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tvList = null,
  }) {
    return _then(_self.copyWith(
      tvList: null == tvList
          ? _self.tvList
          : tvList // ignore: cast_nullable_to_non_nullable
              as List<TvModel>,
    ));
  }
}

/// Adds pattern-matching-related methods to [TvResponse].
extension TvResponsePatterns on TvResponse {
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
    TResult Function(_TvResponse value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TvResponse() when $default != null:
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
    TResult Function(_TvResponse value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TvResponse():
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
    TResult? Function(_TvResponse value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TvResponse() when $default != null:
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
    TResult Function(@JsonKey(name: 'results') List<TvModel> tvList)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TvResponse() when $default != null:
        return $default(_that.tvList);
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
    TResult Function(@JsonKey(name: 'results') List<TvModel> tvList) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TvResponse():
        return $default(_that.tvList);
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
    TResult? Function(@JsonKey(name: 'results') List<TvModel> tvList)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TvResponse() when $default != null:
        return $default(_that.tvList);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TvResponse implements TvResponse {
  const _TvResponse(
      {@JsonKey(name: 'results') required final List<TvModel> tvList})
      : _tvList = tvList;
  factory _TvResponse.fromJson(Map<String, dynamic> json) =>
      _$TvResponseFromJson(json);

  final List<TvModel> _tvList;
  @override
  @JsonKey(name: 'results')
  List<TvModel> get tvList {
    if (_tvList is EqualUnmodifiableListView) return _tvList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tvList);
  }

  /// Create a copy of TvResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TvResponseCopyWith<_TvResponse> get copyWith =>
      __$TvResponseCopyWithImpl<_TvResponse>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TvResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TvResponse &&
            const DeepCollectionEquality().equals(other._tvList, _tvList));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_tvList));

  @override
  String toString() {
    return 'TvResponse(tvList: $tvList)';
  }
}

/// @nodoc
abstract mixin class _$TvResponseCopyWith<$Res>
    implements $TvResponseCopyWith<$Res> {
  factory _$TvResponseCopyWith(
          _TvResponse value, $Res Function(_TvResponse) _then) =
      __$TvResponseCopyWithImpl;
  @override
  @useResult
  $Res call({@JsonKey(name: 'results') List<TvModel> tvList});
}

/// @nodoc
class __$TvResponseCopyWithImpl<$Res> implements _$TvResponseCopyWith<$Res> {
  __$TvResponseCopyWithImpl(this._self, this._then);

  final _TvResponse _self;
  final $Res Function(_TvResponse) _then;

  /// Create a copy of TvResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tvList = null,
  }) {
    return _then(_TvResponse(
      tvList: null == tvList
          ? _self._tvList
          : tvList // ignore: cast_nullable_to_non_nullable
              as List<TvModel>,
    ));
  }
}

// dart format on
