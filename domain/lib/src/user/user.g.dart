// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
      exercisesSolved: (json['exercisesSolved'] as num).toInt(),
      difficultyConfig: DifficultyConfig.fromJson(
          json['difficultyConfig'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
      'exercisesSolved': instance.exercisesSolved,
      'difficultyConfig': instance.difficultyConfig.toJson(),
    };
