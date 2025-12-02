import 'package:freezed_annotation/freezed_annotation.dart';

// https://pub.dev/packages/json_serializable#enums
@JsonEnum(valueField: 'sign')
enum ArithmeticalOperation {
  @JsonValue('+')
  addition('+'),
  @JsonValue('-')
  subtraction('-'),
  @JsonValue('×')
  multiplication('×'),
  @JsonValue('÷')
  division('÷');

  final String sign;

  const ArithmeticalOperation(this.sign);
}
