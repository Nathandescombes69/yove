import 'package:get/get.dart';
import 'package:yove/domain/feature/user/entities/user.dart';

import '../../../../infrastructure/dtos/chat_dto.dart';

class Chat {
  int? id;
  User? userOne;
  User? userTwo;
  int? userTwoId;
  String? idFirebaseChat;
  User? otherUser;
  int? appointmentID;

  Chat({
    this.id,
    this.userOne,
    this.userTwo,
    this.idFirebaseChat,
    this.userTwoId,
    this.otherUser,
    this.appointmentID,
  });

  User? get me => Get.find<User>().id == userOne?.id ? userOne : userTwo;
  User? get notMe => Get.find<User>().id != userOne?.id ? userOne : userTwo;

  @override
  String toString() {
    return """
    id => $id
    userOne => $userOne
    userTwo => $userTwo
    userTwoId => $userTwoId
    idFirebaseChat => $idFirebaseChat
    otherUser => $otherUser
    appointmentID => $appointmentID
    """;
  }
}

extension OnChat on Chat {
  Chat copyWith({
    int? id,
    User? userOne,
    User? userTwo,
    String? idFirebaseChat,
    int? userTwoId,
    User? otherUser,
    int? appointmentID,
  }) {
    return Chat(
      id: id ?? this.id,
      userOne: userOne ?? this.userOne,
      userTwo: userTwo ?? this.userTwo,
      idFirebaseChat: idFirebaseChat ?? this.idFirebaseChat,
      otherUser: otherUser ?? this.otherUser,
      userTwoId: userTwoId ?? this.userTwoId,
      appointmentID: appointmentID ?? this.appointmentID,
    );
  }

  ChatDto get toDto {
    return ChatDto(
        userOne: userOne?.toDto,
        userTwo: userTwo?.toDto,
        idFirebaseChat: idFirebaseChat,
        otherUser: otherUser?.toDto,
        id: id,
        userTwoID: userTwoId,
        appointmentID: appointmentID);
  }
}

extension OnListChat on List<Chat> {
  List<ChatDto> get toDto {
    List<ChatDto> list = [];
    forEach((entity) => list.add(entity.toDto));
    return list;
  }
}

extension OnListChatDto on List<ChatDto> {
  List<Chat> get toEntity {
    List<Chat> list = [];
    forEach((dto) => list.add(dto.toEntity));
    return list;
  }
}

extension OnChatDto on ChatDto {
  Chat get toEntity {
    return Chat(
      id: id,
      userOne: userOne?.toEntity,
      userTwo: userTwo?.toEntity,
      idFirebaseChat: idFirebaseChat,
      userTwoId: userTwoID,
      otherUser: otherUser?.toEntity,
      appointmentID: appointmentID,
    );
  }
}
