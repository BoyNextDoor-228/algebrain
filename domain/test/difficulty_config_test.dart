import 'dart:convert';

import 'package:algebrain_domain/domain.dart';
import 'package:test/test.dart';

const difficultyConfigJson = '''
{
  "maxNumberLength": 2,
  "allowedOperations": ["÷", "+", "×", "-"],
  "allowNegativeNumbers": true,
  "allowFractionalNumbers": true,
  "timerDuration": 60000000
}
''';

void main() {
  group('Difficulty config test', () {
    late final DifficultyConfig difficultyConfig;

    const timerDuration = Duration(minutes: 1);

    const allowedOperations = {
      ArithmeticalOperation.division,
      ArithmeticalOperation.addition,
      ArithmeticalOperation.multiplication,
      ArithmeticalOperation.subtraction,
    };

    setUp(() {
      difficultyConfig = DifficultyConfig(
        maxNumberLength: 2,
        allowedOperations: allowedOperations,
        allowNegativeNumbers: true,
        allowFractionalNumbers: true,
        timerDuration: timerDuration,
      );
    });

    test("DifficultyConfig's toJson", () {
      final json = difficultyConfig.toJson();
      expect(json, equals(jsonDecode(difficultyConfigJson)));
    });

    test("DifficultyConfig's fromJson", () {
      final parsedDifficultyConfig =
          DifficultyConfig.fromJson(jsonDecode(difficultyConfigJson));
      expect(difficultyConfig, equals(parsedDifficultyConfig));
    });
  });
}
