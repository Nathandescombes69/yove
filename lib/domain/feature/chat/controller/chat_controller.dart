import 'package:yove/domain/feature/chat/entities/chat.dart';
import 'package:yove/domain/feature/chat_exist/entities/chat_exist.dart';
import 'package:yove/infrastructure/repositories/chat_repository.dart';

class ChatController {
  final ChatRepository chatRepository;

  ChatController({
    required this.chatRepository,
  });

  Future<Chat> create(Chat chat) async {
    return (await chatRepository.createChat(chat.toDto)).toEntity;
  }

  Future<List<Chat>> index() async {
    return (await chatRepository.index()).toEntity;
  }

  Future<Chat> getOneById(int id) async {
    return (await chatRepository.getOneById(id)).toEntity;
  }

  Future<ChatExist> chatExist(int idUserTwo) async {
    return (await chatRepository.chatExist(idUserTwo)).toEntity;
  }
}
