import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:yove/domain/feature/availability/controller/availability_controller.dart';
import 'package:yove/domain/feature/chat/controller/chat_controller.dart';
import 'package:yove/domain/feature/chat/entities/chat.dart';
import 'package:yove/domain/feature/check_availability/entities/check_availability.dart';
import 'package:yove/domain/feature/service/controller/service_controller.dart';
import 'package:yove/domain/feature/user/controller/user_controller.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/infrastructure/exceptions/ApiException.dart';
import 'package:yove/presentation/core/helpers/utils.dart';
import 'package:yove/presentation/navigation/routes.dart';

class HomeViewController extends GetxController
    with StateMixin, GetSingleTickerProviderStateMixin {
  final UserController userController;
  final ServiceController serviceController;
  final AvailabilityController availabilityController;
  final ChatController chatController;

  HomeViewController({
    required this.userController,
    required this.serviceController,
    required this.availabilityController,
    required this.chatController,
  });

  var selectedIndex = 0.obs;

  List<User> profileAvalaible = [];

  List<Chat> chat = [];

  late TabController tabController;

  bool isProfileDisponible = false;

  @override
  void onInit() async {
    change(null, status: RxStatus.loading());

    tabController = TabController(length: 3, vsync: this);

    chat = await chatController.index();

    if (!kIsWeb) {
      await getFCMToken();
    }

    print(profileAvalaible.length);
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

  void changeTab(int index) {
    tabController.index = index;
    refresh();
  }

  Future logout() async {
    await userController.logOut();

    Get.offAllNamed(Routes.LOGIN);
  }

  Future submitPhoto(Uint8List fileByte, String fileName) async {
    try {
      Get.back();
      change(null, status: RxStatus.loading());
      String message = await userController.uploadPhoto(fileByte, fileName);
      User? user = await userController.me();

      if (user != null) {
        Get.replace<User>(user);
      }

      change(state, status: RxStatus.success());
      snackBarSuccess(message);
    } catch (e) {
      change(state, status: RxStatus.success());
      if (e is ApiException) {
        snackBarError(e.message);
      } else {
        snackBarError("Erreur lors du chargement de l'image");
      }
    }
  }

  Future filterUser(CheckAvailability checkAvailability) async {
    profileAvalaible =
        await availabilityController.checkAvailability(checkAvailability);
    isProfileDisponible = true;
    refresh();
    print(profileAvalaible.length);
  }

  Future getFCMToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    print("FCM Token: $token");

    await userController.saveToken(Get.find<User>().id!, token ?? "");
  }

  Future refreshChat() async {
    chat = await chatController.index();
    refresh();
  }
}
