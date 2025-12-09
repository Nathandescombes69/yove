import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:yove/domain/feature/chat/entities/chat.dart';
import 'package:yove/infrastructure/api/rest_api_repository.dart';
import 'package:get/get.dart';
import 'package:yove/infrastructure/dtos/chat_dto.dart';
import 'package:yove/infrastructure/dtos/chat_exist_dto.dart';
import 'package:yove/infrastructure/dtos/service_dto.dart';
import 'package:yove/infrastructure/exceptions/ApiException.dart';

class ChatRepository extends RestApiRepository {
  ChatRepository({
    required GetHttpClient client,
  }) : super(
          controller: '/chat',
          client: client,
        );

  Future<ChatDto> createChat(ChatDto chatDto) async {
    try {
      Response<dynamic> response = Response();

      print(jsonEncode(chatDto.toJson()));
      response =
          await client.post("$controller", body: jsonEncode(chatDto.toJson()));
      print("responseStatus ${response.status}");
      print("responseStatusCode ${response.statusCode}");
      print("responseStatusText ${response.statusText}");
      print("response ${response.bodyString}");
      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        return ChatDto.fromJson(response.body["chat"]);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<ChatDto>> index() async {
    try {
      Response<dynamic> response = Response();

      response = await client.get("$controller");

      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        return response.body.map<ChatDto>((e) {
          return ChatDto.fromJson(e);
        }).toList();
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<ChatDto> getOneById(int id) async {
    try {
      Response<dynamic> response = Response();

      response = await client.get("$controller/$id");

      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        return ChatDto.fromJson(response.body);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<ChatExistDto> chatExist(int idUserTwo) async {
    try {
      Response<dynamic> response = Response();

      response = await client.post("$controller-exist", body: """
          {
            "user_two_id": $idUserTwo
          }
      """);

      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        return ChatExistDto.fromJson(response.body);
      }
    } catch (e) {
      rethrow;
    }
  }
}
