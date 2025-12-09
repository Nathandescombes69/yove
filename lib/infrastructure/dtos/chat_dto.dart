// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/infrastructure/dtos/user_dto.dart';

part 'chat_dto.freezed.dart';
part 'chat_dto.g.dart';

@freezed
abstract class ChatDto with _$ChatDto {
  const factory ChatDto({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'user_one') UserDto? userOne,
    @JsonKey(name: 'user_two') UserDto? userTwo,
    @JsonKey(name: 'user_two_id') int? userTwoID,
    @JsonKey(name: 'id_firebase_chat') String? idFirebaseChat,
    @JsonKey(name: 'other_user') UserDto? otherUser,
    @JsonKey(name: 'appointment_id') int? appointmentID,
  }) = _ChatDto;

  factory ChatDto.fromJson(Map<String, dynamic> json) =>
      _$ChatDtoFromJson(json);
}

extension OnChatDtoJson on Map<String, dynamic> {
  ChatDto get toChatDto => ChatDto.fromJson(this);
}

extension OnListChatDtoJson on List<Map<String, dynamic>> {
  List<ChatDto> get toChatDtos => map<ChatDto>((e) => e.toChatDto).toList();
}
