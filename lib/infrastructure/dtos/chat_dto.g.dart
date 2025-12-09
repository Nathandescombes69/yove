// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatDto _$ChatDtoFromJson(Map<String, dynamic> json) => _ChatDto(
      id: (json['id'] as num?)?.toInt(),
      userOne: json['user_one'] == null
          ? null
          : UserDto.fromJson(json['user_one'] as Map<String, dynamic>),
      userTwo: json['user_two'] == null
          ? null
          : UserDto.fromJson(json['user_two'] as Map<String, dynamic>),
      userTwoID: (json['user_two_id'] as num?)?.toInt(),
      idFirebaseChat: json['id_firebase_chat'] as String?,
      otherUser: json['other_user'] == null
          ? null
          : UserDto.fromJson(json['other_user'] as Map<String, dynamic>),
      appointmentID: (json['appointment_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ChatDtoToJson(_ChatDto instance) => <String, dynamic>{
      'id': instance.id,
      'user_one': instance.userOne,
      'user_two': instance.userTwo,
      'user_two_id': instance.userTwoID,
      'id_firebase_chat': instance.idFirebaseChat,
      'other_user': instance.otherUser,
      'appointment_id': instance.appointmentID,
    };
