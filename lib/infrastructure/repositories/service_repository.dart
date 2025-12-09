import 'dart:convert';

import 'package:yove/infrastructure/api/rest_api_repository.dart';
import 'package:get/get.dart';
import 'package:yove/infrastructure/dtos/service_dto.dart';
import 'package:yove/infrastructure/exceptions/ApiException.dart';

class ServiceRepository extends RestApiRepository {
  ServiceRepository({
    required GetHttpClient client,
  }) : super(
          controller: '/service',
          client: client,
        );

  Future<String> createMassService(List<ServiceDto> serviceDto) async {
    try {
      Response<dynamic> response = Response();

      print(jsonEncode(serviceDto));
      response = await client.post("/services/mass-create", body: """
          {
            "services": ${jsonEncode(serviceDto)}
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

  Future<String> deleteService(int id) async {
    try {
      Response<dynamic> response = Response();

      response = await client.delete("/service/$id");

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

  Future<ServiceDto> getOneById(int id) async {
    try {
      Response<dynamic> response = Response();

      response = await client.get("$controller/$id");

      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        return ServiceDto.fromJson(response.body);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<String>> getServicesNames(String search) async {
    try {
      Response<dynamic> response = await client.post(
        "/services/search",
        body: """
        {
          "search": "$search"
        }
      """,
      );

      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        // On force le type List<String>
        final List<dynamic> rawList = response.body["result"];
        return rawList.map((e) => e.toString()).toList();
      }
    } catch (e) {
      rethrow;
    }
  }
}
