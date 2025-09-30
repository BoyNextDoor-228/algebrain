import 'package:algebrain_domain/domain.dart';
import 'package:test/test.dart';

void main() {
  group('TwoDigitsFractionalNumber extension test', () {
    test('Testing .keepTwoFractionDigits() on 4321.12945678', () {
      expect(4321.12945678.keepTwoFractionDigits(), 4321.12);
    });

    test('Testing .keepTwoFractionDigits() on 24.2', () {
      expect(24.2.keepTwoFractionDigits(), 24.2);
    });

    test('Testing .keepTwoFractionDigits() on 228.69', () {
      expect(228.69.keepTwoFractionDigits(), 228.69);
    });

    test('Testing .keepTwoFractionDigits() on (12 / 2) expression', () {
      expect((12 / 2).keepTwoFractionDigits(), 6);
    });

    test('Testing .keepTwoFractionDigits() on -13.37', () {
      expect((-13.37).keepTwoFractionDigits(), -13.37);
    });

    test('Testing .keepTwoFractionDigits() on -1.337', () {
      expect((-1.337).keepTwoFractionDigits(), -1.33);
    });

    test('Testing .keepTwoFractionDigits() on -1337', () {
      expect((-1337).keepTwoFractionDigits(), -1337);
    });

    test('Testing .keepTwoFractionDigits() on -133.7', () {
      expect((-133.7).keepTwoFractionDigits(), -133.7);
    });
  });
}
