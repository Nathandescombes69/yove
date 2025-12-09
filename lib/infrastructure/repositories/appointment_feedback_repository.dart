import 'dart:convert';

import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/infrastructure/api/rest_api_repository.dart';
import 'package:get/get.dart';
import 'package:yove/infrastructure/dtos/appointment_dto.dart';
import 'package:yove/infrastructure/dtos/appointment_feedback_dto.dart';
import 'package:yove/infrastructure/dtos/chat_dto.dart';
import 'package:yove/infrastructure/exceptions/ApiException.dart';

class AppointmentFeedbackRepository extends RestApiRepository {
  AppointmentFeedbackRepository({
    required GetHttpClient client,
  }) : super(
          controller: '/appointment-feedback',
          client: client,
        );

  Future<String> createAppointmentFeedback(
      AppointmentFeedbackDto appointmentFeedbackDto) async {
    try {
      Response<dynamic> response = Response();

      response = await client.post("$controller",
          body: jsonEncode(appointmentFeedbackDto.toJson()));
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

  Future<List<AppointmentFeedbackDto>> index(int idArtist) async {
    try {
      Response<dynamic> response = Response();

      response = await client.get("$controller/$idArtist");

      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        return response.body["appointmentFeedback"]
            .map<AppointmentFeedbackDto>((e) {
          return AppointmentFeedbackDto.fromJson(e);
        }).toList();
      }
    } catch (e) {
      rethrow;
    }
  }
}
