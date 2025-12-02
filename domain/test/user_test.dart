import 'dart:convert';

import 'package:algebrain_domain/domain.dart';
import 'package:test/test.dart';

import 'mock_data.dart';

void main() {
  group('User test', () {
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

    final user = User.create(difficultyConfig).copyWith(exercisesSolved: 22);

    test("User's toJson", () {
      final json = user.toJson();
      expect(json, equals(jsonDecode(mockUserJson)));
    });

    test("User's fromJson", () {
      final parsedUser = User.fromJson(jsonDecode(mockUserJson));
      expect(user, equals(parsedUser));
    });
  });
}
