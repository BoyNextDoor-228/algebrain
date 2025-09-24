// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'difficulty_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DifficultyConfig {
  int get maxNumberLength;
  Set<ArithmeticalOperation> get allowedOperations;
  bool get allowNegativeNumbers;
  bool get allowFractionalNumbers;
  Duration? get timerDuration;

  /// Create a copy of DifficultyConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DifficultyConfigCopyWith<DifficultyConfig> get copyWith =>
      _$DifficultyConfigCopyWithImpl<DifficultyConfig>(
          this as DifficultyConfig, _$identity);

  /// Serializes this DifficultyConfig to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DifficultyConfig &&
            (identical(other.maxNumberLength, maxNumberLength) ||
                other.maxNumberLength == maxNumberLength) &&
            const DeepCollectionEquality()
                .equals(other.allowedOperations, allowedOperations) &&
            (identical(other.allowNegativeNumbers, allowNegativeNumbers) ||
                other.allowNegativeNumbers == allowNegativeNumbers) &&
            (identical(other.allowFractionalNumbers, allowFractionalNumbers) ||
                other.allowFractionalNumbers == allowFractionalNumbers) &&
            (identical(other.timerDuration, timerDuration) ||
                other.timerDuration == timerDuration));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      maxNumberLength,
      const DeepCollectionEquality().hash(allowedOperations),
      allowNegativeNumbers,
      allowFractionalNumbers,
      timerDuration);

  @override
  String toString() {
    return 'DifficultyConfig(maxNumberLength: $maxNumberLength, allowedOperations: $allowedOperations, allowNegativeNumbers: $allowNegativeNumbers, allowFractionalNumbers: $allowFractionalNumbers, timerDuration: $timerDuration)';
  }
}

/// @nodoc
abstract mixin class $DifficultyConfigCopyWith<$Res> {
  factory $DifficultyConfigCopyWith(
          DifficultyConfig value, $Res Function(DifficultyConfig) _then) =
      _$DifficultyConfigCopyWithImpl;
  @useResult
  $Res call(
      {int maxNumberLength,
      Set<ArithmeticalOperation> allowedOperations,
      bool allowNegativeNumbers,
      bool allowFractionalNumbers,
      Duration? timerDuration});
}

/// @nodoc
class _$DifficultyConfigCopyWithImpl<$Res>
    implements $DifficultyConfigCopyWith<$Res> {
  _$DifficultyConfigCopyWithImpl(this._self, this._then);

  final DifficultyConfig _self;
  final $Res Function(DifficultyConfig) _then;

  /// Create a copy of DifficultyConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? maxNumberLength = null,
    Object? allowedOperations = null,
    Object? allowNegativeNumbers = null,
    Object? allowFractionalNumbers = null,
    Object? timerDuration = freezed,
  }) {
    return _then(_self.copyWith(
      maxNumberLength: null == maxNumberLength
          ? _self.maxNumberLength
          : maxNumberLength // ignore: cast_nullable_to_non_nullable
              as int,
      allowedOperations: null == allowedOperations
          ? _self.allowedOperations
          : allowedOperations // ignore: cast_nullable_to_non_nullable
              as Set<ArithmeticalOperation>,
      allowNegativeNumbers: null == allowNegativeNumbers
          ? _self.allowNegativeNumbers
          : allowNegativeNumbers // ignore: cast_nullable_to_non_nullable
              as bool,
      allowFractionalNumbers: null == allowFractionalNumbers
          ? _self.allowFractionalNumbers
          : allowFractionalNumbers // ignore: cast_nullable_to_non_nullable
              as bool,
      timerDuration: freezed == timerDuration
          ? _self.timerDuration
          : timerDuration // ignore: cast_nullable_to_non_nullable
              as Duration?,
    ));
  }
}

/// Adds pattern-matching-related methods to [DifficultyConfig].
extension DifficultyConfigPatterns on DifficultyConfig {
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
    TResult Function(_DifficultyConfig value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DifficultyConfig() when $default != null:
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
    TResult Function(_DifficultyConfig value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DifficultyConfig():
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
    TResult? Function(_DifficultyConfig value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DifficultyConfig() when $default != null:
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
            int maxNumberLength,
            Set<ArithmeticalOperation> allowedOperations,
            bool allowNegativeNumbers,
            bool allowFractionalNumbers,
            Duration? timerDuration)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DifficultyConfig() when $default != null:
        return $default(
            _that.maxNumberLength,
            _that.allowedOperations,
            _that.allowNegativeNumbers,
            _that.allowFractionalNumbers,
            _that.timerDuration);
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
            int maxNumberLength,
            Set<ArithmeticalOperation> allowedOperations,
            bool allowNegativeNumbers,
            bool allowFractionalNumbers,
            Duration? timerDuration)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DifficultyConfig():
        return $default(
            _that.maxNumberLength,
            _that.allowedOperations,
            _that.allowNegativeNumbers,
            _that.allowFractionalNumbers,
            _that.timerDuration);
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
            int maxNumberLength,
            Set<ArithmeticalOperation> allowedOperations,
            bool allowNegativeNumbers,
            bool allowFractionalNumbers,
            Duration? timerDuration)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DifficultyConfig() when $default != null:
        return $default(
            _that.maxNumberLength,
            _that.allowedOperations,
            _that.allowNegativeNumbers,
            _that.allowFractionalNumbers,
            _that.timerDuration);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _DifficultyConfig extends DifficultyConfig {
  _DifficultyConfig(
      {required final int maxNumberLength,
      required final Set<ArithmeticalOperation> allowedOperations,
      required final bool allowNegativeNumbers,
      required final bool allowFractionalNumbers,
      final Duration? timerDuration})
      : super._(
            maxNumberLength: maxNumberLength,
            allowedOperations: allowedOperations,
            allowNegativeNumbers: allowNegativeNumbers,
            allowFractionalNumbers: allowFractionalNumbers,
            timerDuration: timerDuration);
  factory _DifficultyConfig.fromJson(Map<String, dynamic> json) =>
      _$DifficultyConfigFromJson(json);

  /// Create a copy of DifficultyConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DifficultyConfigCopyWith<_DifficultyConfig> get copyWith =>
      __$DifficultyConfigCopyWithImpl<_DifficultyConfig>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DifficultyConfigToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DifficultyConfig &&
            (identical(other.maxNumberLength, maxNumberLength) ||
                other.maxNumberLength == maxNumberLength) &&
            const DeepCollectionEquality()
                .equals(other._allowedOperations, _allowedOperations) &&
            (identical(other.allowNegativeNumbers, allowNegativeNumbers) ||
                other.allowNegativeNumbers == allowNegativeNumbers) &&
            (identical(other.allowFractionalNumbers, allowFractionalNumbers) ||
                other.allowFractionalNumbers == allowFractionalNumbers) &&
            (identical(other.timerDuration, timerDuration) ||
                other.timerDuration == timerDuration));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      maxNumberLength,
      const DeepCollectionEquality().hash(_allowedOperations),
      allowNegativeNumbers,
      allowFractionalNumbers,
      timerDuration);

  @override
  String toString() {
    return 'DifficultyConfig(maxNumberLength: $maxNumberLength, allowedOperations: $allowedOperations, allowNegativeNumbers: $allowNegativeNumbers, allowFractionalNumbers: $allowFractionalNumbers, timerDuration: $timerDuration)';
  }
}

/// @nodoc
abstract mixin class _$DifficultyConfigCopyWith<$Res>
    implements $DifficultyConfigCopyWith<$Res> {
  factory _$DifficultyConfigCopyWith(
          _DifficultyConfig value, $Res Function(_DifficultyConfig) _then) =
      __$DifficultyConfigCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int maxNumberLength,
      Set<ArithmeticalOperation> allowedOperations,
      bool allowNegativeNumbers,
      bool allowFractionalNumbers,
      Duration? timerDuration});
}

/// @nodoc
class __$DifficultyConfigCopyWithImpl<$Res>
    implements _$DifficultyConfigCopyWith<$Res> {
  __$DifficultyConfigCopyWithImpl(this._self, this._then);

  final _DifficultyConfig _self;
  final $Res Function(_DifficultyConfig) _then;

  /// Create a copy of DifficultyConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? maxNumberLength = null,
    Object? allowedOperations = null,
    Object? allowNegativeNumbers = null,
    Object? allowFractionalNumbers = null,
    Object? timerDuration = freezed,
  }) {
    return _then(_DifficultyConfig(
      maxNumberLength: null == maxNumberLength
          ? _self.maxNumberLength
          : maxNumberLength // ignore: cast_nullable_to_non_nullable
              as int,
      allowedOperations: null == allowedOperations
          ? _self._allowedOperations
          : allowedOperations // ignore: cast_nullable_to_non_nullable
              as Set<ArithmeticalOperation>,
      allowNegativeNumbers: null == allowNegativeNumbers
          ? _self.allowNegativeNumbers
          : allowNegativeNumbers // ignore: cast_nullable_to_non_nullable
              as bool,
      allowFractionalNumbers: null == allowFractionalNumbers
          ? _self.allowFractionalNumbers
          : allowFractionalNumbers // ignore: cast_nullable_to_non_nullable
              as bool,
      timerDuration: freezed == timerDuration
          ? _self.timerDuration
          : timerDuration // ignore: cast_nullable_to_non_nullable
              as Duration?,
    ));
  }
}

// dart format on
