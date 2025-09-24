// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'difficulty_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DifficultyConfig _$DifficultyConfigFromJson(Map<String, dynamic> json) =>
    _DifficultyConfig(
      maxNumberLength: (json['maxNumberLength'] as num).toInt(),
      allowedOperations: (json['allowedOperations'] as List<dynamic>)
          .map((e) => $enumDecode(_$ArithmeticalOperationEnumMap, e))
          .toSet(),
      allowNegativeNumbers: json['allowNegativeNumbers'] as bool,
      allowFractionalNumbers: json['allowFractionalNumbers'] as bool,
      timerDuration: json['timerDuration'] == null
          ? null
          : Duration(microseconds: (json['timerDuration'] as num).toInt()),
    );

Map<String, dynamic> _$DifficultyConfigToJson(_DifficultyConfig instance) =>
    <String, dynamic>{
      'maxNumberLength': instance.maxNumberLength,
      'allowedOperations': instance.allowedOperations
          .map((e) => _$ArithmeticalOperationEnumMap[e]!)
          .toList(),
      'allowNegativeNumbers': instance.allowNegativeNumbers,
      'allowFractionalNumbers': instance.allowFractionalNumbers,
      'timerDuration': instance.timerDuration?.inMicroseconds,
    };

const _$ArithmeticalOperationEnumMap = {
  ArithmeticalOperation.addition: '+',
  ArithmeticalOperation.subtraction: '-',
  ArithmeticalOperation.multiplication: '×',
  ArithmeticalOperation.division: '÷',
};
