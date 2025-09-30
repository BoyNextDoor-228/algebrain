import 'package:algebrain_domain/domain.dart';
import 'package:test/test.dart';

void main() {
  group('IsNumberFractional extension test', () {
    test('Testing .isFractional on 83.0', () {
      expect(83.0.isFractional, isFalse);
    });

    test('Testing .isFractional on 83', () {
      expect(83.isFractional, isFalse);
    });

    test('Testing .isFractional on -83.1', () {
      expect((-83.1).isFractional, isTrue);
    });

    test('Testing .isFractional on 82.12', () {
      expect(82.12.isFractional, isTrue);
    });

    test('Testing .isFractional on 83.19', () {
      expect(83.19.isFractional, isTrue);
    });

    test('Testing .isFractional on -83.8', () {
      expect((-83.8).isFractional, isTrue);
    });

    test('Testing .isFractional on 83.91314314', () {
      expect(83.91314314.isFractional, isTrue);
    });
  });
}
