import 'dart:convert';

import 'package:yove/domain/feature/check_availability/entities/check_availability.dart';
import 'package:yove/infrastructure/api/rest_api_repository.dart';
import 'package:get/get.dart';
import 'package:yove/infrastructure/dtos/availability_dto.dart';
import 'package:yove/infrastructure/dtos/check_availability_dto.dart';
import 'package:yove/infrastructure/dtos/service_dto.dart';
import 'package:yove/infrastructure/dtos/user_dto.dart';
import 'package:yove/infrastructure/exceptions/ApiException.dart';

class AvailabilityRepository extends RestApiRepository {
  AvailabilityRepository({
    required GetHttpClient client,
  }) : super(
          controller: '/availabilities',
          client: client,
        );

  Future<String> createMassAvailabilities(
      List<AvailabilityDto> availabilityDto) async {
    try {
      Response<dynamic> response = Response();

      response = await client.post("/availabilities/mass-store", body: """
          {
            "availabilities": ${jsonEncode(availabilityDto)}
          }""");

      print(response.bodyString);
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

  Future<List<UserDto>> checkAvailability(
      CheckAvailabilityDto checkAvailabilityDto) async {
    try {
      Response<dynamic> response = Response();

      print(jsonEncode(checkAvailabilityDto.toJson()));

      response = await client.post("/users/available",
          body: jsonEncode(checkAvailabilityDto.toJson()));

      print(response.bodyString);
      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        return response.body.map<UserDto>((e) {
          return UserDto.fromJson(e);
        }).toList();
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<String> reattributeAvailabilities(
      List<AvailabilityDto> availabilityDto) async {
    try {
      Response<dynamic> response = Response();

      response = await client.put("/availabilities/reattribute", body: """
          {
            "availabilities": ${jsonEncode(availabilityDto)}
          }""");

      print(response.bodyString);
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
}
