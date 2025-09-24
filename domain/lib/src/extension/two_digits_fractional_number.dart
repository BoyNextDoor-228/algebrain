extension TwoDigitsFractionalNumber on double {
  /// Removes fraction digits, but keeps first two or one.
  ///
  /// Example:
  /// ``` dart
  /// (4321.12945678).keepTwoFractionDigits(); // 4321.12
  /// (24.2).keepTwoFractionDigits(); // 24.2
  /// (228.69).keepTwoFractionDigits(); // 228.69
  /// (12/2).keepTwoFractionDigits(); // 6
  /// ```
  double keepTwoFractionDigits() {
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
