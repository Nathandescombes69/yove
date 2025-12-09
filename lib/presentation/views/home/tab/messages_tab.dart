import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/navigation/routes.dart';
import 'package:yove/presentation/views/home/home_view_controller.dart';

class MessagesTab extends GetView<HomeViewController> {
  MessagesTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () async {
          await controller.refreshChat();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 15,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                "Messagerie",
                style: kTitleStyle,
              ),
            ),
            SizedBox(
              height: 15,
            ),
            controller.chat.isNotEmpty
                ? ListView.builder(
                    shrinkWrap: true,
                    itemCount: controller.chat.length,
                    itemBuilder: (ctx, i) => GestureDetector(
                      onTap: () {
                        Get.toNamed(Routes.CHAT + "/${controller.chat[i].id}");
                      },
                      child: Column(
                        children: [
                          Divider(
                            thickness: 1,
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Row(
                            children: [
                              Container(
                                height: 50,
                                width: 50,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image: NetworkImage(controller.chat[i]
                                              .otherUser?.profilePicture ??
                                          "")),
                                  color: Colors.grey,
                                  shape: BoxShape.circle,
                                ),
                                margin: EdgeInsets.only(
                                    bottom: 10, right: 10, left: 20),
                              ),
                              Padding(
                                padding: EdgeInsetsGeometry.only(top: 5),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "${controller.chat[i].otherUser?.firstName} ${controller.chat[i].otherUser?.lastName}",
                                      style: kTitleTwoStyle.copyWith(
                                          fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      "Ouvrir la discussion",
                                      style: kTitleTwoStyle.copyWith(
                                          fontWeight: FontWeight.w300),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                  child: Align(
                                alignment: Alignment.centerRight,
                                child: Icon(
                                  Icons.chevron_right,
                                  size: 30,
                                ),
                              )),
                              SizedBox(
                                width: 15,
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          if (i + 1 == controller.chat.length)
                            Divider(
                              thickness: 1,
                            ),
                        ],
                      ),
                    ),
                  )
                : Center(
                    child: Text(
                    "Vous n'avez aucun message",
                    style: kTitleTwoStyle.copyWith(fontWeight: FontWeight.w300),
                  )),
          ],
        ),
      ),
    );
  }
}
