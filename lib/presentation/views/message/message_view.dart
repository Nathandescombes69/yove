import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/check_availability/entities/check_availability.dart';
import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/presentation/core/helpers/date_operation.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/ask_date.dart';
import 'package:yove/presentation/core/widgets/dialog_chose_service.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/core/widgets/n_textformfield.dart';
import 'package:yove/presentation/core/widgets/recap_offer.dart';
import 'package:yove/presentation/views/message/message_view_controller.dart';

class MessageView extends GetView<MessageViewController> {
  MessageView() : super();

  @override
  Widget build(BuildContext context) {
    return controller.obx((state) => _buildContent(context));
  }

  Widget _buildContent(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: kBackgroundColor,
        body: Stack(
          children: [
            Column(
              children: [
                Container(
                  width: Get.width,
                  padding: EdgeInsets.all(8),
                  color: Colors.white,
                  child: Row(
                    // crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: Icon(Icons.chevron_left)),
                      SizedBox(
                        width: 10,
                      ),
                      GestureDetector(
                        onTap: () {
                          controller.bottomSheetProfile();
                        },
                        child: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.cover,
                                image: NetworkImage(
                                    controller.chat.otherUser?.profilePicture ??
                                        "")),
                            color: Colors.grey,
                            shape: BoxShape.circle,
                          ),
                          margin: EdgeInsets.only(right: 10),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          controller.bottomSheetProfile();
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${controller.chat.otherUser?.firstName} ${controller.chat.otherUser?.lastName}",
                              style: kTitleTwoStyle.copyWith(
                                  fontWeight: FontWeight.bold),
                            ),
                            if (Get.isRegistered<CheckAvailability>()) ...[
                              Text(
                                Get.find<CheckAvailability>().service ?? "",
                                style: kTextSmallStyle.copyWith(
                                    fontWeight: FontWeight.w300),
                              ),
                              if (Get.isRegistered<CheckAvailability>() &&
                                  Get.find<CheckAvailability>().datetime !=
                                      null)
                                Text(
                                  formatDateTime(
                                      Get.find<CheckAvailability>().datetime!),
                                  style: kTextSmallStyle.copyWith(
                                      fontWeight: FontWeight.w300),
                                ),
                            ]
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                StreamBuilder<QuerySnapshot>(
                  stream: controller.listenMessages(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return Center(child: CircularProgressIndicator());
                    }

                    final docs = snapshot.data!.docs;

                    return Container(
                      height: Get.height - 180,
                      child: ListView.builder(
                        controller: controller.scrollController,
                        shrinkWrap: true,
                        itemCount: docs.length,
                        itemBuilder: (context, index) {
                          final data = docs[index];
                          final docData = data.data() as Map<String, dynamic>;

                          final isMe =
                              docData['sender_id'] == Get.find<User>().id;

                          return Align(
                            alignment: isMe
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: (docData['state'] == null)
                                ? Container(
                                    constraints: BoxConstraints(
                                        maxWidth: Get.width * 0.7),
                                    padding: EdgeInsets.all(10),
                                    margin: EdgeInsets.symmetric(
                                        vertical: 5, horizontal: 10),
                                    decoration: BoxDecoration(
                                      color: isMe
                                          ? kPrimary
                                          : Colors.grey.shade300,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      docData['content'],
                                      style: TextStyle(
                                        color:
                                            isMe ? Colors.white : Colors.black,
                                      ),
                                    ),
                                  )
                                : Column(
                                    children: [
                                      Container(
                                        constraints: BoxConstraints(
                                            maxWidth: Get.width * 0.7),
                                        padding: EdgeInsets.all(10),
                                        margin: EdgeInsets.symmetric(
                                            vertical: 5, horizontal: 10),
                                        decoration: BoxDecoration(
                                          color: isMe
                                              ? kPrimary.withOpacity(0.8)
                                              : Colors.grey.shade300,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Column(
                                          children: [
                                            Text(
                                              docData['content'],
                                              style: TextStyle(
                                                color: isMe
                                                    ? Colors.white
                                                    : Colors.black,
                                              ),
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            !(Get.find<User>().isArtist ??
                                                    false)
                                                ? Text(
                                                    docData["state"] == 0
                                                        ? "En attente"
                                                        : docData["state"] == 1
                                                            ? "Accepté"
                                                            : docData["state"] ==
                                                                    2
                                                                ? "Refusé"
                                                                : docData["state"] ==
                                                                        3
                                                                    ? "Rendez-vous annulé"
                                                                    : "Rendez-vous fini",
                                                    style: TextStyle(
                                                        color: isMe
                                                            ? Colors.white
                                                            : Colors.black,
                                                        fontStyle:
                                                            FontStyle.italic),
                                                  )
                                                : docData["state"] == 0
                                                    ? Row(
                                                        children: [
                                                          NButton(
                                                            backgroundColor:
                                                                kPrimary,
                                                            titleText:
                                                                "Accepté",
                                                            onPressed: () {
                                                              controller
                                                                  .acceptOffer(
                                                                      docData,
                                                                      data.id);
                                                            },
                                                            littleSize: true,
                                                          ),
                                                          SizedBox(
                                                            width: 5,
                                                          ),
                                                          NButton(
                                                            backgroundColor:
                                                                kPrimary,
                                                            titleText: "Refusé",
                                                            onPressed: () {
                                                              controller
                                                                  .declineOffer(
                                                                      data.id);
                                                            },
                                                            littleSize: true,
                                                          )
                                                        ],
                                                      )
                                                    : Text(
                                                        docData["state"] == 1
                                                            ? "Offre accepté"
                                                            : docData["state"] ==
                                                                    2
                                                                ? "Offre refusé"
                                                                : docData["state"] ==
                                                                        3
                                                                    ? "Rendez-vous annulé"
                                                                    : "Rendez-vous fini",
                                                        style: TextStyle(
                                                            color: isMe
                                                                ? Colors.white
                                                                : Colors.black,
                                                            fontStyle: FontStyle
                                                                .italic),
                                                      )
                                          ],
                                        ),
                                      ),
                                      if (docData["state"] == 1 &&
                                          (docData["ratingArtist"] == null &&
                                                  (Get.find<User>().isArtist ??
                                                      false) ||
                                              docData["ratingClient"] == null &&
                                                  !(Get.find<User>().isArtist ??
                                                      false)))
                                        Container(
                                          constraints: BoxConstraints(
                                              maxWidth: Get.width * 0.7),
                                          padding: EdgeInsets.all(10),
                                          margin: EdgeInsets.symmetric(
                                              vertical: 5, horizontal: 10),
                                          decoration: BoxDecoration(
                                            color: isMe
                                                ? kPrimary.withOpacity(0.8)
                                                : Colors.grey.shade300,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Column(
                                            children: [
                                              Text(
                                                "Le rendez-vous est-il passé ?",
                                                style: TextStyle(
                                                  color: isMe
                                                      ? Colors.white
                                                      : Colors.black,
                                                ),
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Row(
                                                children: [
                                                  NButton(
                                                    backgroundColor: kPrimary,
                                                    titleText: "Oui",
                                                    onPressed: () async {
                                                      await controller
                                                          .bottomSheetRating(
                                                              data.id);
                                                    },
                                                    littleSize: true,
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  NButton(
                                                    backgroundColor: kPrimary,
                                                    titleText: "Non",
                                                    onPressed: () async {
                                                      await controller
                                                          .rendezVousAnnule(
                                                              data.id);
                                                    },
                                                    littleSize: true,
                                                  )
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                          );
                        },
                      ),
                    );
                  },
                ),
                SizedBox(
                  height: 40,
                ),
              ],
            ),
            Positioned(
              bottom: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!(Get.find<User>().isArtist ?? false))
                    Padding(
                      padding: const EdgeInsets.only(left: 16.0),
                      child: SizedBox(
                        height: 40,
                        child: NButton(
                            backgroundColor: kPrimary,
                            titleText: "Faire une offre",
                            onPressed: () async {
                              Service? selectedService;
                              DateTime? date;

                              if (Get.isRegistered<CheckAvailability>()) {
                                date = Get.find<CheckAvailability>().datetime;
                              }
                              await Get.dialog(DialogChoseService(
                                  services:
                                      controller.chat.otherUser?.services ?? [],
                                  onSubmit: (service) {
                                    print(service);
                                    selectedService = service;
                                    Get.back();
                                  }));
                              if (date == null) {
                                await Get.dialog(
                                    AskDate(onSubmit: (dateResponse) {
                                  date = dateResponse;
                                  Get.back();
                                }));
                              }

                              if (selectedService != null && date != null) {
                                await Get.dialog(RecapOffer(
                                    service: selectedService!,
                                    datetime: date!,
                                    onSubmit: (boolean) {
                                      Get.back();
                                      if (boolean) {
                                        controller.sendMessage({
                                          'sender_id': Get.find<User>().id,
                                          'content':
                                              "Offre pour ${selectedService?.serviceName} le ${formatDateTime(date!)}",
                                          'created_at':
                                              FieldValue.serverTimestamp(),
                                          'isOffer': true,
                                          'state':
                                              0, // 0 = En attente / 1 = accepted / 2 = Refused / 3 = Annulé / 4 = fini
                                          'service_id': selectedService?.id,
                                          'date': date,
                                        });
                                      }
                                    }));
                              }
                            }),
                      ),
                    ),
                  Container(
                    height: 40,
                    margin: EdgeInsets.only(top: 10),
                    width: Get.width,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 16,
                        ),
                        Expanded(
                          child: NTextFormField(
                            textEditingController: controller.messageController,
                            placeholder: "Ecrivez votre message",
                          ),
                        ),
                        GestureDetector(
                          onTap: () async {
                            String messageToSend =
                                controller.messageController.text;
                            controller.messageController.clear();
                            await controller.sendMessage({
                              'sender_id': Get.find<User>().id,
                              'content': messageToSend,
                              'created_at': FieldValue.serverTimestamp(),
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.all(8),
                            margin: EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              color: kPrimary,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Icon(
                              Icons.send,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
