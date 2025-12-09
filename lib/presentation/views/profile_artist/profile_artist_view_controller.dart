import 'package:flutter/widgets.dart';
import 'package:uuid/uuid.dart';
import 'package:yove/domain/feature/appointment_feedback/controller/appointment_feedback_controller.dart';
import 'package:yove/domain/feature/appointment_feedback/entities/appointment_feedback.dart';
import 'package:yove/domain/feature/chat/controller/chat_controller.dart';
import 'package:yove/domain/feature/chat/entities/chat.dart';
import 'package:yove/domain/feature/chat_exist/entities/chat_exist.dart';
import 'package:yove/domain/feature/user/controller/user_controller.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/infrastructure/exceptions/ApiException.dart';
import 'package:yove/presentation/core/helpers/utils.dart';
import 'package:yove/presentation/navigation/routes.dart';

class ProfileArtistViewController extends GetxController with StateMixin {
  final UserController userController;
  final ChatController chatController;
  final AppointmentFeedbackController feedbackController;

  ProfileArtistViewController({
    required this.userController,
    required this.chatController,
    required this.feedbackController,
  });

  late User userProfile;
  List<AppointmentFeedback> appointmentFeedback = [];

  @override
  void onInit() async {
    change(null, status: RxStatus.loading());

    String idProfile = Get.parameters["id"] ?? "";

    print(idProfile);

    userProfile = await userController.getByID(int.tryParse(idProfile)!);
    appointmentFeedback =
        await feedbackController.index(int.tryParse(idProfile)!);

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

  Future reserve() async {
    try {
      ChatExist chatExist = await chatController.chatExist(userProfile.id!);

      Chat? chat;

      if (!(chatExist.result ?? false)) {
        chat = await chatController.create(
            Chat(userTwoId: userProfile.id, idFirebaseChat: Uuid().v4()));
      } else {
        chat = chatExist.chat;
      }

      Get.toNamed(Routes.CHAT + "/${chat?.id}");
      print(chat);
    } catch (e) {
      if (e is ApiException) {
        snackBarError(e.message);
      } else {
        print(e);
        snackBarError("Erreur lors de la reservation, réessayez plus tard.");
      }
    }
  }
}
