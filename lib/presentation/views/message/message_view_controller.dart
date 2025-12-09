import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:yove/domain/feature/appointment/controller/appointment_controller.dart';
import 'package:yove/domain/feature/appointment/entities/appointment.dart';
import 'package:yove/domain/feature/appointment_feedback/controller/appointment_feedback_controller.dart';
import 'package:yove/domain/feature/appointment_feedback/entities/appointment_feedback.dart';
import 'package:yove/domain/feature/chat/controller/chat_controller.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/chat/entities/chat.dart';
import 'package:yove/domain/feature/service/controller/service_controller.dart';
import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/domain/feature/user/controller/user_controller.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/infrastructure/exceptions/ApiException.dart';
import 'package:yove/presentation/core/helpers/utils.dart';
import 'package:yove/presentation/core/widgets/bottom_sheet_feedback.dart';
import 'package:yove/presentation/core/widgets/profile_widget.dart';
import 'package:yove/presentation/navigation/routes.dart';

class MessageViewController extends GetxController with StateMixin {
  final ChatController chatController;
  final AppointmentController appointmentController;
  final ServiceController serviceController;
  final AppointmentFeedbackController appointmentFeedbackController;
  final UserController userController;

  MessageViewController({
    required this.chatController,
    required this.appointmentController,
    required this.serviceController,
    required this.appointmentFeedbackController,
    required this.userController,
  });

  TextEditingController messageController = TextEditingController();
  late Chat chat;

  ScrollController scrollController = ScrollController();

  @override
  void onInit() async {
    change(null, status: RxStatus.loading());

    String idChat = Get.parameters["id"] ?? "";

    chat = await chatController.getOneById(int.tryParse(idChat)!);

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

  Future<void> sendMessage(Map<String, dynamic> map) async {
    await FirebaseFirestore.instance
        .collection('rooms')
        .doc(chat.idFirebaseChat)
        .collection('messages')
        .add(map);

    scrollController.animateTo(
      scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
    try {
      userController.sendPush(chat.notMe!.id!,
          "Message recu de ${chat.me?.firstName}", map["content"]);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Stream<QuerySnapshot> listenMessages() {
    return FirebaseFirestore.instance
        .collection('rooms')
        .doc(chat.idFirebaseChat)
        .collection('messages')
        .orderBy('created_at', descending: false)
        .snapshots();
  }

  Future declineOffer(String id) async {
    final docRef = FirebaseFirestore.instance
        .collection('rooms')
        .doc(chat.idFirebaseChat)
        .collection('messages')
        .doc(id);

    await docRef.update({
      'state': 2, // 2 = Refusé
      'updated_at': FieldValue.serverTimestamp(),
    });
  }

  Future acceptOffer(Map<String, dynamic> data, String id) async {
    try {
      Service service = await serviceController.getOneById(data["service_id"]);

      Appointment appointment = Appointment(
        overallPrice: service.price,
        serviceId: service.id,
        clientId: chat.userOne?.id,
        artistId: chat.userTwo?.id,
        date: (data["date"] as Timestamp).toDate(),
        chatId: chat.id,
      );

      String message = await appointmentController.create(appointment);

      final docRef = FirebaseFirestore.instance
          .collection('rooms')
          .doc(chat.idFirebaseChat)
          .collection('messages')
          .doc(id);

      final doc = await docRef.get();

      if (!doc.exists) {
        throw Exception("Message introuvable");
      }

      await docRef.update({
        'state': 1, // 2 = Refusé
        'updated_at': FieldValue.serverTimestamp(),
      });

      snackBarSuccess(message);
    } catch (e) {
      print(e);
      snackBarError(e);
    }
  }

  Future rendezVousAnnule(String idMessage) async {
    final docRef = FirebaseFirestore.instance
        .collection('rooms')
        .doc(chat.idFirebaseChat)
        .collection('messages')
        .doc(idMessage);

    await docRef.update({
      'state': 3,
      'updated_at': FieldValue.serverTimestamp(),
    });
  }

  Future bottomSheetRating(String idMessage) async {
    chat = await chatController.getOneById(chat.id!);

    await Get.bottomSheet(BottomSheetFeedback(
      onSubmit: (writtenFeedback, rating) async {
        try {
          String msg =
              await appointmentFeedbackController.create(AppointmentFeedback(
            writtenFeedback: writtenFeedback,
            artistID: chat.otherUser?.id,
            clientID: Get.find<User>().id,
            appointmentID: chat.appointmentID,
            isAppointmentDone: true,
            artistWorkRate: rating,
          ));

          final docRef = FirebaseFirestore.instance
              .collection('rooms')
              .doc(chat.idFirebaseChat)
              .collection('messages')
              .doc(idMessage);

          final doc = await docRef.get();

          if (!doc.exists) {
            throw Exception("Message introuvable");
          }

          Map<String, dynamic> mapUpdate = {};

          if (Get.find<User>().isArtist ?? false) {
            mapUpdate = {
              'ratingArtist': true,
              'updated_at': FieldValue.serverTimestamp(),
            };
          } else {
            mapUpdate = {
              'ratingClient': true,
              'updated_at': FieldValue.serverTimestamp(),
            };
          }
          await docRef.update(mapUpdate);

          final docRefResult = FirebaseFirestore.instance
              .collection('rooms')
              .doc(chat.idFirebaseChat)
              .collection('messages')
              .doc(idMessage);

          final docResult = await docRef.get();

          if (docResult.data()?["ratingClient"] == true &&
              docResult.data()?["ratingArtist"] == true) {
            docRefResult.update({
              "state": 4,
              'updated_at': FieldValue.serverTimestamp(),
            });
          }

          snackBarSuccess(msg);

          Get.offAllNamed(Routes.HOME);
        } catch (e) {
          if (e is ApiException) {
            snackBarError(e.message);
          } else {
            snackBarError("Erreur lors de l'envoi de votre avis.");
          }
        }
      },
    ));
  }

  Future bottomSheetProfile() async {
    await Get.bottomSheet(ProfileWidget(user: chat.otherUser!),
        isScrollControlled: true);
  }
}
