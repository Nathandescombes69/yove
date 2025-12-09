import 'package:yove/domain/feature/chat/entities/chat.dart';

import '../../../../infrastructure/dtos/chat_exist_dto.dart';

class ChatExist {
  bool? result;
  Chat? chat;
  ChatExist({
    this.result,
    this.chat,
  });
}

extension OnChatExist on ChatExist {
  ChatExist copyWith({
    bool? result,
    Chat? chat,
  }) {
    return ChatExist(
      result: result ?? this.result,
      chat: chat ?? this.chat,
    );
  }

  ChatExistDto get toDto {
    return ChatExistDto(
      result: result,
      chat: chat?.toDto,
    );
  }
}

extension OnListChatExist on List<ChatExist> {
  List<ChatExistDto> get toDto {
    List<ChatExistDto> list = [];
    forEach((entity) => list.add(entity.toDto));
    return list;
  }
}

extension OnListChatExistDto on List<ChatExistDto> {
  List<ChatExist> get toEntity {
    List<ChatExist> list = [];
    forEach((dto) => list.add(dto.toEntity));
    return list;
  }
}

extension OnChatExistDto on ChatExistDto {
  ChatExist get toEntity {
    return ChatExist(
      result: result,
      chat: chat?.toEntity,
    );
  }
}
