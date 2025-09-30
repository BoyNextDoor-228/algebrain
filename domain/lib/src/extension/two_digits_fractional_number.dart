extension TwoDigitsFractionalNumber on num {
  /// Removes fraction digits (if present), but keeps first two or one.
  ///
  /// Example:
  /// ``` dart
  /// 4321.12945678.keepTwoFractionDigits(); // 4321.12
  /// 24.2.keepTwoFractionDigits();   // 24.2
  /// 228.69.keepTwoFractionDigits(); // 228.69
  /// (12/2).keepTwoFractionDigits(); // 6
  /// (-13.37).keepTwoFractionDigits(); // -13.37
  /// (-1.337).keepTwoFractionDigits(); // -1.33
  /// (-1337).keepTwoFractionDigits();  // -1337
  /// (-133.7).keepTwoFractionDigits(); // -133.7
  /// ```
  num keepTwoFractionDigits() {
    final numberString = toString();

    if (!numberString.contains('.')) {
      return this;
    }

    final firstFractionDigitIndex = numberString.lastIndexOf('.') + 1;

    final fractionDigitsAmount = numberString.length - firstFractionDigitIndex;

    final padFromDot = fractionDigitsAmount == 1 ? 1 : 2;

    return double.parse(
      numberString.substring(0, firstFractionDigitIndex + padFromDot),
    );
  }
}
