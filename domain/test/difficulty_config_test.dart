import 'dart:convert';

import 'package:algebrain_domain/domain.dart';
import 'package:test/test.dart';

import 'mock_data.dart';

void main() {
  group('Difficulty config test', () {
    const timerDuration = Duration(minutes: 1);

    const allowedOperations = {
      ArithmeticalOperation.division,
      ArithmeticalOperation.addition,
      ArithmeticalOperation.multiplication,
      ArithmeticalOperation.subtraction,
    };

    final difficultyConfig = DifficultyConfig(
      maxNumberLength: 2,
      allowedOperations: allowedOperations,
      allowNegativeNumbers: true,
      allowFractionalNumbers: true,
      timerDuration: timerDuration,
    );

    test("DifficultyConfig's toJson", () {
      final json = difficultyConfig.toJson();
      expect(json, equals(jsonDecode(mockDifficultyConfigJson)));
    });

    test("DifficultyConfig's fromJson", () {
      final parsedDifficultyConfig =
          DifficultyConfig.fromJson(jsonDecode(mockDifficultyConfigJson));
      expect(difficultyConfig, equals(parsedDifficultyConfig));
    });
  });
}
