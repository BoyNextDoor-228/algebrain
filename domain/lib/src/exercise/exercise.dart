import 'dart:math';

import '../extension/is_number_fractional.dart';
import '../extension/two_digits_fractional_number.dart';
import '../arithmetical_operation/arithmetical_operation.dart';
import '../difficulty_config/difficulty_config.dart';

class Exercise {
  /// Creates an [Exercise] with custom set [numbers].
  ///
  /// Pass [difficultyConfig] to describe, how difficult [Exercise] can be.
  ///
  /// Notice: [numbers] must contain EXACT 2 numbers and no zeros.
  /// Also [numbers] must satisfy conditions, described in [difficultyConfig].
  Exercise({required this.numbers, required this.difficultyConfig}) {
    assert(numbers.length == 2, 'Exercise must have two numbers to count');
    assert(!numbers.contains(0), 'There must be no zeros among numbers.');
    assert(_numbersPassNegativityCheck(), 'All numbers must be positive');
    assert(_numbersPassFractionalityCheck(), 'All numbers must be integer');

    _operation = _getRandomArithmeticalOperation(
      difficultyConfig.allowedOperations,
    );
  }

  /// Creates an [Exercise] with randomly generated [numbers].
  ///
  /// [numbers] are generated, according conditions, described in
  /// [difficultyConfig].
  factory Exercise.generate({required DifficultyConfig difficultyConfig}) =>
      Exercise(
        numbers: List.unmodifiable([
          _generateNumber(difficultyConfig),
          _generateNumber(difficultyConfig),
        ]),
        difficultyConfig: difficultyConfig,
      );

  /// List of numbers to be counted.
  ///
  /// Must contain 2 numbers. Can't contain zeros.
  /// Must satisfy conditions, described in [difficultyConfig].
  final List<num> numbers;

  /// Difficulty configuration for current [Exercise].
  final DifficultyConfig difficultyConfig;

  /// [ArithmeticalOperation], which current [Exercise] has to perform.
  late final ArithmeticalOperation _operation;

  /// Checks, if [numbers] can be negative.
  bool _numbersPassNegativityCheck() {
    if (difficultyConfig.allowNegativeNumbers) {
      return true;
    }

    return numbers.every((number) => !number.isNegative);
  }

  /// Checks if [numbers] can be fractional.
  bool _numbersPassFractionalityCheck() {
    if (difficultyConfig.allowFractionalNumbers) {
      return true;
    }

    return numbers.every((number) => !number.isFractional);
  }

  // TODO(BoyNextDoor-228): This may be useful, if there're more than 2 numbers.
  // /// Randomly fills [_operationsList] with [ArithmeticalOperation]s,
  // /// which are allowed to appear in current [Exercise].
  // void _initializeOperationsList() {
  //   for (int i = 1; i < numbers.length; i++) {
  //     _operationsList.add(
  //       _getRandomArithmeticalOperation(difficultyConfig.allowedOperations),
  //     );
  //   }
  // }

  /// Generates a random number, based on conditions, described in
  /// [difficultyConfig].
  static num _generateNumber(DifficultyConfig difficultyConfig) {
    final random = Random();

    // First, we have to decide, how many digits must number contain.
    // '+ 1' means random number from 1 to [difficultyConfig.maxNumberLength].
    final digitsAmount = random.nextInt(difficultyConfig.maxNumberLength) + 1;

    // Second, we must find maximal number, which has [digitsAmount] digits.
    // If number has 3 digits, so it maximal value is 999.
    // If 2 digits - 99.
    final maxNumber = pow(10, digitsAmount) - 1;

    // Third, we generate random number. despite conditions of [difficultyConfig].
    // At this step [result] may be a number from 0 to [maxNumber]. Also it may
    // be either integer or fractional.
    num result = (random.nextDouble() * maxNumber).keepTwoFractionDigits();

    // Now we apply conditions, described in [difficultyConfig].
    if (!difficultyConfig.allowFractionalNumbers) {
      result = result.truncate();
    }

    if (!difficultyConfig.allowNegativeNumbers) {
      result = result.abs();
    }

    // Here we randomly make [result] negative, if [difficultyConfig] allows that.
    if (difficultyConfig.allowNegativeNumbers && random.nextBool()) {
      result = result * -1;
    }

    // As there's no point for [Exercise] to count zeros, this method doesn't
    // have to return a zero.
    if (result == 0) {
      return _generateNumber(difficultyConfig);
    }

    return result;
  }

  /// Returns a [String], which displays sequence of numbers and arithmetical
  /// operation.
  @override
  String toString() {
    String result = '';

    for (int i = 0; i < numbers.length; i++) {
      result = numbers[i].isNegative
          ? '$result(${numbers[i]})'
          : '$result${numbers[i]}';
      if (i == 0) {
        result = '$result${_operation.sign}';
      }
    }

    return result;

    // TODO(BoyNextDoor-228): This may be useful, if there're more than 2 numbers.
    // for (int i = 0; i < numbers.length; i++) {
    //   result = numbers[i].isNegative
    //       ? '$result(${numbers[i]})'
    //       : '$result${numbers[i]}';
    //   if (numbers.length != i + 1) {
    //     result = '$result${_operationsList[i].sign}';
    //   }
    // }
  }

  /// Returns a random [ArithmeticalOperation] from passed [operations] set.
  ArithmeticalOperation _getRandomArithmeticalOperation(
    Set<ArithmeticalOperation> operations,
  ) =>
      operations.elementAt(Random().nextInt(operations.length));

  /// Returns a number which is a result of performing an [operation]
  /// between [firstNumber] and [secondNumber].
  num _countTwoNumbers(
    num firstNumber,
    num secondNumber,
    ArithmeticalOperation operation,
  ) {
    switch (operation) {
      case ArithmeticalOperation.addition:
        return firstNumber + secondNumber;
      case ArithmeticalOperation.subtraction:
        return firstNumber - secondNumber;
      case ArithmeticalOperation.multiplication:
        return firstNumber * secondNumber;
      case ArithmeticalOperation.division:
        return firstNumber / secondNumber;
    }
  }

  /// Returns a number, which is a result of counting [numbers], using
  /// [_operation].
  num _count() => _countTwoNumbers(numbers.first, numbers.last, _operation)
      .keepTwoFractionDigits();

  /// Determines, if passed [answer] is correct for current [Exercise].
  bool isAnswerCorrect(num answer) => answer == _count();
}
