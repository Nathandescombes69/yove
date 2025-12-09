import 'dart:convert';
import 'dart:typed_data';

import 'package:yove/infrastructure/api/rest_api_repository.dart';
import 'package:get/get.dart';
import 'package:yove/infrastructure/exceptions/ApiException.dart';

import '../dtos/user_dto.dart';

class UserRepository extends RestApiRepository {
  UserRepository({
    required GetHttpClient client,
  }) : super(
          controller: '/user',
          client: client,
        );

  Future<List<UserDto>> indexArtist() async {
    try {
      Response<dynamic> response = Response();

      response = await client.get("/artists");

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

  Future<UserDto> getByID(int id) async {
    try {
      Response<dynamic> response = Response();

      response = await client.get("/artists/$id");

      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        return UserDto.fromJson(response.body);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<UserDto> register(UserDto userDto) async {
    try {
      Response<dynamic> response = Response();

      response =
          await client.post("/register", body: jsonEncode(userDto.toJson()));

      print(response.bodyString);
      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        return UserDto.fromJson(response.body["user"]);
      }
    } catch (e) {
      print(e);
      rethrow;
    }
  }

  Future<UserDto> login(String password, String mail) async {
    try {
      Response<dynamic> response = Response();

      response = await client.post("/login", body: """
      {
        "email": "$mail",
        "password": "$password"
      }
""");

      print(response.bodyString);

      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        return UserDto.fromJson(response.body["user"]);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<UserDto> me() async {
    try {
      Response<dynamic> response = Response();

      response = await client.get("/me");

      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        return UserDto.fromJson(response.body["user"]);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> logout() async {
    try {
      Response<dynamic> response = Response();

      response = await client.post("/logout");

      print(response.bodyString);

      if (response.hasError) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body["error"]);
      } else {
        return true;
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<String> uploadPhoto(Uint8List fileByte, String fileName) async {
    try {
      final formData = FormData({
        'profile_picture': MultipartFile(fileByte, filename: fileName),
      });

      Response<dynamic> response = Response();

      response = await client.post(
        "/user/profile-picture",
        body: formData,
        contentType: 'multipart/form-data',
      );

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

  Future<String> saveToken(int idUser, String token) async {
    try {
      Response<dynamic> response = Response();

      response = await client.post("/user-token/$idUser", body: """
      {
        "token": "$token"
      }
""");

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

  Future<String> sendPush(int idUser, String title, String contenu) async {
    try {
      Response<dynamic> response = Response();

      response = await client.post("/push/$idUser", body: """
      {
        "title": "$title",
        "content": "$contenu"
      }
      """);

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
