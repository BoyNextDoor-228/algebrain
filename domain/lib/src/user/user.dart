import 'package:algebrain_domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.g.dart';
part 'user.freezed.dart';

@freezed
abstract class User with _$User {
  const factory User._({
    /// Amount of solved exercises.
    required int exercisesSolved,

    /// Current [DifficultyConfig] to be applied on exercises.
    required DifficultyConfig difficultyConfig,
  }) = _User;

  /// Creates a [User].
  ///
  /// Default amount of solved exercises is zero.
  /// If no [difficultyConfig] passed, [DifficultyConfig.byDefault] will be used
  /// by default.
  factory User.create(DifficultyConfig? difficultyConfig) => User._(
        exercisesSolved: 0,
        difficultyConfig: difficultyConfig ?? DifficultyConfig.byDefault(),
      );

  factory User.fromJson(Map<String, Object?> json) => _$UserFromJson(json);
}
