import 'dart:typed_data';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:yove/domain/feature/appointment/controller/appointment_controller.dart';
import 'package:yove/domain/feature/appointment/entities/appointment.dart';
import 'package:yove/domain/feature/appointment_feedback/controller/appointment_feedback_controller.dart';
import 'package:yove/domain/feature/appointment_feedback/entities/appointment_feedback.dart';
import 'package:yove/domain/feature/availability/controller/availability_controller.dart';
import 'package:yove/domain/feature/availability/entities/availability.dart';
import 'package:yove/domain/feature/chat/controller/chat_controller.dart';
import 'package:yove/domain/feature/chat/entities/chat.dart';
import 'package:yove/domain/feature/service/controller/service_controller.dart';
import 'package:yove/domain/feature/user/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/infrastructure/exceptions/ApiException.dart';
import 'package:yove/presentation/core/helpers/utils.dart';
import 'package:yove/presentation/navigation/routes.dart';

class HomeArtistViewController extends GetxController
    with StateMixin, GetSingleTickerProviderStateMixin {
  final UserController userController;
  final ServiceController serviceController;
  final AvailabilityController availabilityController;
  final ChatController chatController;
  final AppointmentController appointmentController;
  final AppointmentFeedbackController feedbackController;

  HomeArtistViewController({
    required this.userController,
    required this.availabilityController,
    required this.serviceController,
    required this.chatController,
    required this.feedbackController,
    required this.appointmentController,
  });

  var selectedIndex = 0.obs;

  late TabController tabController;
  final box = GetStorage();

  List<Chat> chat = [];

  List<Appointment> appointment = [];
  List<AppointmentFeedback> appointmentFeedback = [];

  @override
  void onInit() async {
    change(null, status: RxStatus.loading());

    tabController = TabController(length: 3, vsync: this);
    chat = await chatController.index();
    appointmentFeedback = await feedbackController.index(Get.find<User>().id!);

    Get.replace<User>(await userController.me() ?? Get.find<User>());

    appointment = await appointmentController.index();

    if (!kIsWeb) {
      await getFCMToken();
    }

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

  Future logout() async {
    await userController.logOut();

    Get.offAllNamed(Routes.LOGIN);
  }

  Future refreshChat() async {
    chat = await chatController.index();
    refresh();
  }

  void changeTab(int index) {
    tabController.index = index;
    refresh();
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

  Future submitAvailabilities(List<Availability> availabilities) async {
    try {
      String msg = await availabilityController
          .reattributeAvailabilities(availabilities);
      Get.back();
      Get.replace<User>(
          Get.find<User>().copyWith(availabilities: availabilities));
      snackBarSuccess(msg);
    } catch (e) {
      if (e is ApiException) {
        snackBarError(e.message);
      } else {
        snackBarError("Erreur lors de la modification des disponibilités");
      }
    }
  }

  Future getFCMToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    print("FCM Token: $token");

    await userController.saveToken(Get.find<User>().id!, token ?? "");
  }

  Future refreshData() async {
    Get.replace<User>(await userController.me() ?? User());
    refresh();
  }
}
