import 'dart:convert';

import 'package:yove/domain/feature/chat/entities/chat.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/infrastructure/api/rest_api_repository.dart';
import 'package:get/get.dart';
import 'package:yove/infrastructure/dtos/appointment_dto.dart';
import 'package:yove/infrastructure/dtos/chat_dto.dart';
import 'package:yove/infrastructure/dtos/service_dto.dart';
import 'package:yove/infrastructure/exceptions/ApiException.dart';

class AppointmentRepository extends RestApiRepository {
  AppointmentRepository({
    required GetHttpClient client,
  }) : super(
          controller: '/appointments',
          client: client,
        );

  Future<String> createAppointment(AppointmentDto appointmentDto) async {
    try {
      Response<dynamic> response = Response();

      print(jsonEncode(appointmentDto.toJson()));
      response = await client.post("$controller",
          body: jsonEncode(appointmentDto.toJson()));
      print("response ${response.bodyString}");
      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        return response.body["message"];
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<AppointmentDto>> index() async {
    try {
      Response<dynamic> response = Response();

      response = await client.get("$controller/${Get.find<User>().id}");

      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        return response.body["appointments"].map<AppointmentDto>((e) {
          return AppointmentDto.fromJson(e);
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
}
