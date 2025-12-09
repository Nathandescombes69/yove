import 'package:yove/domain/feature/user/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/infrastructure/exceptions/ApiException.dart';
import 'package:yove/presentation/core/helpers/utils.dart';
import 'package:yove/presentation/navigation/routes.dart';

class LoginViewController extends GetxController with StateMixin {
  final UserController userController;

  LoginViewController({
    required this.userController,
  });

  TextEditingController mailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final box = GetStorage();

  @override
  void onInit() async {
    change(null, status: RxStatus.loading());

    super.onInit();
  }

  @override
  void onReady() async {
    change(state, status: RxStatus.success());

    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  @override
  void refresh() {
    super.refresh();
  }

  Future login() async {
    try {
      User? user = await userController.login(
          passwordController.text, mailController.text);

      if (user != null) {
        await Get.put<User>(user, permanent: true);
        Get.offAllNamed(Routes.HOME);
      }
    } catch (e) {
      print(e);
      if (e is ApiException) {
        snackBarError(e.message);
      } else {
        snackBarError("Erreur lors de la connexion, réessayez plus tard");
      }
    }
  }
}
