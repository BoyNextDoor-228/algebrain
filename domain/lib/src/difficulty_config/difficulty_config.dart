import 'package:freezed_annotation/freezed_annotation.dart';

import '../arithmetical_operation/arithmetical_operation.dart';

part 'difficulty_config.g.dart';

part 'difficulty_config.freezed.dart';

@freezed
abstract class DifficultyConfig with _$DifficultyConfig {
  DifficultyConfig._({
    required this.maxNumberLength,
    required this.allowedOperations,
    required this.allowNegativeNumbers,
    required this.allowFractionalNumbers,
    this.timerDuration,
  })  : assert(maxNumberLength >= 1, 'Numbers must contain at least 1 digit.'),
        assert(
          allowedOperations.isNotEmpty,
          'At least one arithmetic operation must be provided',
        );

  /// Describes difficulty for a single [Exercise].
  ///
  /// [maxNumberLength] describes maximum allowed amount of digits in an
  /// [Exercise].
  ///
  /// [allowedOperations] is a set of arithmetical operations, which can
  /// be used in an [Exercise]
  ///
  /// [allowNegativeNumbers] describes, if an [Exercise] can include
  /// negative numbers.
  ///
  /// [allowFractionalNumbers] describes, if an [Exercise] can include
  /// negative numbers.
  ///
  /// [timerDuration] represents a [Duration] for a timer if [Exercise]
  /// should be done in a specific time.
  factory DifficultyConfig({
    required int maxNumberLength,
    required Set<ArithmeticalOperation> allowedOperations,
    required bool allowNegativeNumbers,
    required bool allowFractionalNumbers,
    Duration? timerDuration,
  }) = _DifficultyConfig;

  /// Maximum amount of digits in a single number.
  @override
  final int maxNumberLength;

  /// Set of arithmetical operations, which will be used in an [Exercise].
  ///
  /// NOTICE!!!
  /// Because of some unidentified problem in [Freezed] and\or [JsonSerializable],
  /// this property gets generated wrong in freezed.dart file, so that this
  /// model can't be used as it fails in runtime.
  ///
  /// The problem is generated piece of code, which represents '==' operator
  /// override, has unnecessary underscore sign in this property, so it looks
  /// like 'other._allowedOperations', but other properties are named just as they
  /// should.
  ///
  /// By removing this underscore manually, the whole model works fine.
  ///
  /// May be the reason of this generation is trying to use [Set] of [Enum]s,
  /// because [Set] of other types also generates just fine.
  @override
  final Set<ArithmeticalOperation> allowedOperations;

  /// Describes, if an [Exercise] can include negative numbers.
  @override
  final bool allowNegativeNumbers;

  /// Describes, if an [Exercise] can include fractional numbers.
  @override
  final bool allowFractionalNumbers;

  /// Represents a [Duration] for a timer if [Exercise] should be done in
  /// a specific time.
  @override
  final Duration? timerDuration;

  /// Creates a [DifficultyConfig] with default values:
  /// [maxNumberLength] is 2,
  /// [allowedOperations] includes only [ArithmeticalOperation.addition],
  /// [allowedOperations] and [allowFractionalNumbers] are [False].
  factory DifficultyConfig.byDefault() => DifficultyConfig(
        maxNumberLength: 2,
        allowedOperations: {ArithmeticalOperation.addition},
        allowNegativeNumbers: false,
        allowFractionalNumbers: false,
      );

  factory DifficultyConfig.fromJson(Map<String, Object?> json) =>
      _$DifficultyConfigFromJson(json);
}
