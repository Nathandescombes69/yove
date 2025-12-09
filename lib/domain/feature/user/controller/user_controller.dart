import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:yove/infrastructure/repositories/user_repository.dart';

import '../entities/user.dart';

class UserController {
  final UserRepository userRepository;

  UserController({
    required this.userRepository,
  });

  final box = GetStorage();

  Future<User?> register(User userInfos) {
    return userRepository.register(userInfos.toDto).then((value) {
      box.write("jwt", value.toEntity.jwt);
      return value.toEntity;
    });
  }

  Future<User?> login(String password, String mail) {
    return userRepository.login(password, mail).then((value) {
      box.write("jwt", value.toEntity.jwt);
      return value.toEntity;
    });
  }

  Future<User?> me() {
    return userRepository.me().then((value) => value.toEntity);
  }

  Future<bool> logOut() async {
    await userRepository.logout();
    await box.remove("jwt");
    await Get.delete<User>(force: true);
    return true;
  }

  Future<List<User>> indexArtists() async {
    return (await userRepository.indexArtist()).toEntity;
  }

  Future<User> getByID(int id) async {
    return (await userRepository.getByID(id)).toEntity;
  }

  Future<String> uploadPhoto(Uint8List fileByte, String fileName) async {
    return userRepository.uploadPhoto(fileByte, fileName);
  }

  Future<String> saveToken(int idUser, String token) {
    return userRepository.saveToken(idUser, token);
  }

  Future<String> sendPush(int idUser, String title, String content) {
    return userRepository.sendPush(idUser, title, content);
  }
}
