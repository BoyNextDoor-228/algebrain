import 'package:algebrain_domain/domain.dart';
import 'package:test/test.dart';

void main() {
  const positiveIntNumbers = [322, 228];
  const anyFractionalNumbers = [435.54, -228.69];

  final difficultyConfig = DifficultyConfig(
    maxNumberLength: 3,
    allowedOperations: {ArithmeticalOperation.addition},
    allowNegativeNumbers: false,
    allowFractionalNumbers: false,
  );

  group('Exercise test. No negative and fractional numbers.', () {
    test("Exercise's addition test", () {
      final exercise = Exercise(
          numbers: positiveIntNumbers,
          difficultyConfig: difficultyConfig
              .copyWith(allowedOperations: {ArithmeticalOperation.addition}));

      expect(exercise.isAnswerCorrect(550), isTrue);
    });

    test("Exercise's subtraction test", () {
      final exercise = Exercise(
          numbers: positiveIntNumbers,
          difficultyConfig: difficultyConfig.copyWith(
              allowedOperations: {ArithmeticalOperation.subtraction}));

      expect(exercise.isAnswerCorrect(94), isTrue);
    });

    test("Exercise's multiplication test", () {
      final exercise = Exercise(
          numbers: positiveIntNumbers,
          difficultyConfig: difficultyConfig.copyWith(
              allowedOperations: {ArithmeticalOperation.multiplication}));

      expect(exercise.isAnswerCorrect(73416), isTrue);
    });

    test("Exercise's division test", () {
      final exercise = Exercise(
          numbers: positiveIntNumbers,
          difficultyConfig: difficultyConfig
              .copyWith(allowedOperations: {ArithmeticalOperation.division}));

      expect(exercise.isAnswerCorrect(1.41), isTrue);
    });

    test("Exercise's division test. Wrong answer", () {
      final exercise = Exercise(
          numbers: positiveIntNumbers,
          difficultyConfig: difficultyConfig
              .copyWith(allowedOperations: {ArithmeticalOperation.division}));

      expect(exercise.isAnswerCorrect(0), isFalse);
    });
  });

  group('Exercise test. Negative and fractional numbers allowed.', () {
    test("Exercise's addition test", () {
      final exercise = Exercise(
          numbers: anyFractionalNumbers,
          difficultyConfig: difficultyConfig.copyWith(
            allowedOperations: {ArithmeticalOperation.addition},
            allowNegativeNumbers: true,
            allowFractionalNumbers: true,
          ));

      expect(exercise.isAnswerCorrect(206.85), isTrue);
    });

    test("Exercise's subtraction test", () {
      final exercise = Exercise(
          numbers: anyFractionalNumbers,
          difficultyConfig: difficultyConfig.copyWith(
            allowedOperations: {ArithmeticalOperation.subtraction},
            allowNegativeNumbers: true,
            allowFractionalNumbers: true,
          ));

      expect(exercise.isAnswerCorrect(664.23), isTrue);
    });

    test("Exercise's multiplication test", () {
      final exercise = Exercise(
          numbers: anyFractionalNumbers,
          difficultyConfig: difficultyConfig.copyWith(
            allowedOperations: {ArithmeticalOperation.multiplication},
            allowNegativeNumbers: true,
            allowFractionalNumbers: true,
          ));

      expect(exercise.isAnswerCorrect(-99603.64), isTrue);
    });

    test("Exercise's division test", () {
      final exercise = Exercise(
          numbers: anyFractionalNumbers,
          difficultyConfig: difficultyConfig.copyWith(
            allowedOperations: {ArithmeticalOperation.division},
            allowNegativeNumbers: true,
            allowFractionalNumbers: true,
          ));

      expect(exercise.isAnswerCorrect(-1.9), isTrue);
    });

    test("Exercise's division test. Wrong answer", () {
      final exercise = Exercise(
          numbers: anyFractionalNumbers,
          difficultyConfig: difficultyConfig.copyWith(
            allowedOperations: {ArithmeticalOperation.division},
            allowNegativeNumbers: true,
            allowFractionalNumbers: true,
          ));

      expect(exercise.isAnswerCorrect(0), isFalse);
    });
  });
}
