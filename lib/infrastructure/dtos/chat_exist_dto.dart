// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yove/infrastructure/dtos/chat_dto.dart';

part 'chat_exist_dto.freezed.dart';
part 'chat_exist_dto.g.dart';

@freezed
abstract class ChatExistDto with _$ChatExistDto {
  const factory ChatExistDto({
    @JsonKey(name: 'result') bool? result,
    @JsonKey(name: 'chat') ChatDto? chat,
  }) = _ChatExistDto;

  factory ChatExistDto.fromJson(Map<String, dynamic> json) =>
      _$ChatExistDtoFromJson(json);
}

extension OnChatExistDtoJson on Map<String, dynamic> {
  ChatExistDto get toChatExistDto => ChatExistDto.fromJson(this);
}

extension OnListChatExistDtoJson on List<Map<String, dynamic>> {
  List<ChatExistDto> get toChatExistDtos =>
      map<ChatExistDto>((e) => e.toChatExistDto).toList();
}
