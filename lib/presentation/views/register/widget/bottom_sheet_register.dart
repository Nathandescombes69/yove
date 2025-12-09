import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/create_availabilities.dart';
import 'package:yove/presentation/core/widgets/create_service.dart';
import 'package:yove/presentation/core/widgets/import_profile_picture.dart';
import 'package:yove/presentation/navigation/routes.dart';
import 'package:yove/presentation/views/register/register_login_view_controller.dart';

class BottomSheetRegisterView extends GetView<RegisterLoginViewController> {
  BottomSheetRegisterView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Container(
      color: Colors.white,
      child: Column(
        children: [
          SizedBox(
            height: Get.mediaQuery.padding.top,
          ),
          Padding(
            padding: EdgeInsetsGeometry.all(16),
            child: Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                  onTap: () {
                    if ((controller.tabController.index == 0 ||
                            controller.tabController.index == 1) &&
                        (Get.find<User>().isArtist ?? false)) {
                      controller.tabController.index++;
                    } else {
                      Get.back();
                      Get.offAllNamed(Routes.HOME);
                    }
                  },
                  child: Text(
                    "Passer cette étape",
                    style: kTextSmallStyle.copyWith(color: Colors.grey),
                  )),
            ),
          ),
          Expanded(
            child: TabBarView(controller: controller.tabController, children: [
              ImportProfilePicture(
                onSubmit: (fileByte, fileName) async {
                  if (fileByte == null || fileName == null) {
                    Get.back();
                  } else {
                    await controller.submitPhoto(fileByte, fileName);
                  }
                },
              ),
              CreateAvailabilities(onSubmit: (availabilities) async {
                await controller.submitAvailabilities(availabilities);
              }),
              CreateService(
                serviceController: controller.serviceController,
                onSubmit: (services) async {
                  await controller.submitServices(services);
                },
              ),
            ]),
          ),
        ],
      ),
    ));
  }
}
