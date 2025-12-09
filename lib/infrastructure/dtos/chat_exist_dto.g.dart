// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_exist_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatExistDto _$ChatExistDtoFromJson(Map<String, dynamic> json) =>
    _ChatExistDto(
      result: json['result'] as bool?,
      chat: json['chat'] == null
          ? null
          : ChatDto.fromJson(json['chat'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChatExistDtoToJson(_ChatExistDto instance) =>
    <String, dynamic>{
      'result': instance.result,
      'chat': instance.chat,
    };
