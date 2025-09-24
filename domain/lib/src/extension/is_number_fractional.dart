extension IsNumberFractional on num {
  /// Determines if number is fractional.
  ///
  /// Example:
  /// ``` dart
  /// 83.0.isFractional // false
  /// 83.isFractional   // false
  /// (-83.1).isFractional // true
  /// 83.12.isFractional   // true
  /// 83.19.isFractional   // true
  /// (-83.8).isFractional // true
  /// 83.91314314.isFractional  // true
  /// ```
  bool get isFractional => this - truncate() != 0;
}
