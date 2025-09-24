import 'package:freezed_annotation/freezed_annotation.dart';

// https://pub.dev/packages/json_serializable#enums
@JsonEnum(valueField: 'sign')
enum ArithmeticalOperation {
  addition('+'),
  subtraction('-'),
  multiplication('×'),
  division('÷');

  final String sign;

  const ArithmeticalOperation(this.sign);
}
