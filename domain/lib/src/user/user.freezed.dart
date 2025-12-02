// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$User {
  /// Amount of solved exercises.
  int get exercisesSolved;

  /// Current [DifficultyConfig] to be applied on exercises.
  DifficultyConfig get difficultyConfig;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserCopyWith<User> get copyWith =>
      _$UserCopyWithImpl<User>(this as User, _$identity);

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is User &&
            (identical(other.exercisesSolved, exercisesSolved) ||
                other.exercisesSolved == exercisesSolved) &&
            (identical(other.difficultyConfig, difficultyConfig) ||
                other.difficultyConfig == difficultyConfig));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, exercisesSolved, difficultyConfig);

  @override
  String toString() {
    return 'User(exercisesSolved: $exercisesSolved, difficultyConfig: $difficultyConfig)';
  }
}

/// @nodoc
abstract mixin class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) _then) =
      _$UserCopyWithImpl;
  @useResult
  $Res call({int exercisesSolved, DifficultyConfig difficultyConfig});

  $DifficultyConfigCopyWith<$Res> get difficultyConfig;
}

/// @nodoc
class _$UserCopyWithImpl<$Res> implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._self, this._then);

  final User _self;
  final $Res Function(User) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? exercisesSolved = null,
    Object? difficultyConfig = null,
  }) {
    return _then(_self.copyWith(
      exercisesSolved: null == exercisesSolved
          ? _self.exercisesSolved
          : exercisesSolved // ignore: cast_nullable_to_non_nullable
              as int,
      difficultyConfig: null == difficultyConfig
          ? _self.difficultyConfig
          : difficultyConfig // ignore: cast_nullable_to_non_nullable
              as DifficultyConfig,
    ));
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DifficultyConfigCopyWith<$Res> get difficultyConfig {
    return $DifficultyConfigCopyWith<$Res>(_self.difficultyConfig, (value) {
      return _then(_self.copyWith(difficultyConfig: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _User implements User {
  const _User({required this.exercisesSolved, required this.difficultyConfig});
  factory _User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  /// Amount of solved exercises.
  @override
  final int exercisesSolved;

  /// Current [DifficultyConfig] to be applied on exercises.
  @override
  final DifficultyConfig difficultyConfig;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserCopyWith<_User> get copyWith =>
      __$UserCopyWithImpl<_User>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _User &&
            (identical(other.exercisesSolved, exercisesSolved) ||
                other.exercisesSolved == exercisesSolved) &&
            (identical(other.difficultyConfig, difficultyConfig) ||
                other.difficultyConfig == difficultyConfig));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, exercisesSolved, difficultyConfig);

  @override
  String toString() {
    return 'User._(exercisesSolved: $exercisesSolved, difficultyConfig: $difficultyConfig)';
  }
}

/// @nodoc
abstract mixin class _$UserCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$UserCopyWith(_User value, $Res Function(_User) _then) =
      __$UserCopyWithImpl;
  @override
  @useResult
  $Res call({int exercisesSolved, DifficultyConfig difficultyConfig});

  @override
  $DifficultyConfigCopyWith<$Res> get difficultyConfig;
}

/// @nodoc
class __$UserCopyWithImpl<$Res> implements _$UserCopyWith<$Res> {
  __$UserCopyWithImpl(this._self, this._then);

  final _User _self;
  final $Res Function(_User) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? exercisesSolved = null,
    Object? difficultyConfig = null,
  }) {
    return _then(_User(
      exercisesSolved: null == exercisesSolved
          ? _self.exercisesSolved
          : exercisesSolved // ignore: cast_nullable_to_non_nullable
              as int,
      difficultyConfig: null == difficultyConfig
          ? _self.difficultyConfig
          : difficultyConfig // ignore: cast_nullable_to_non_nullable
              as DifficultyConfig,
    ));
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DifficultyConfigCopyWith<$Res> get difficultyConfig {
    return $DifficultyConfigCopyWith<$Res>(_self.difficultyConfig, (value) {
      return _then(_self.copyWith(difficultyConfig: value));
    });
  }
}

// dart format on
