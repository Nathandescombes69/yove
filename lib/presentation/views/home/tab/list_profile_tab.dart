import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:yove/domain/feature/check_availability/entities/check_availability.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/core/widgets/search_profile.dart';
import 'package:yove/presentation/navigation/routes.dart';
import 'package:yove/presentation/views/home/home_view_controller.dart';
import 'package:yove/presentation/views/home/widget/profile_item.dart';

class ListProfileTab extends GetView<HomeViewController> {
  ListProfileTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: !controller.isProfileDisponible
          ? SearchProfile(
              onSubmit: ((availability) async {
                await controller.filterUser(availability);
                Get.put<CheckAvailability>(availability);
              }),
              serviceController: controller.serviceController,
            )
          : showProfile(),
    );
  }

  Widget showProfile() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Profils disponibles",
            style: kTitleStyle,
          ),
          SizedBox(
            height: 10,
          ),
          SizedBox(
            height: 40,
            child: NButton(
                backgroundColor: kPrimary,
                titleText: "Rechercher",
                onPressed: () {
                  controller.isProfileDisponible = false;
                  Get.delete<CheckAvailability>();
                  controller.refresh();
                }),
          ),
          SizedBox(
            height: 20,
          ),
          Expanded(
              child: controller.profileAvalaible.isNotEmpty
                  ? ListView.builder(
                      itemCount: controller.profileAvalaible.length,
                      itemBuilder: (ctx, i) {
                        return Padding(
                          padding: EdgeInsets.only(
                              bottom:
                                  i + 1 == controller.profileAvalaible.length
                                      ? 8.0
                                      : 0),
                          child: GestureDetector(
                              onTap: () {
                                Get.toNamed(Routes.PROFILEARTIST +
                                    "/${controller.profileAvalaible[i].id}");
                              },
                              child: ProfileItem(
                                  user: controller.profileAvalaible[i])),
                        );
                      })
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Aucun profile disponible pour vos recherche",
                            textAlign: TextAlign.center,
                            style: kTitleTwoStyle.copyWith(
                                fontWeight: FontWeight.w300),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          SizedBox(
                            height: 40,
                            child: NButton(
                                backgroundColor: kPrimary,
                                titleText: "Relancer la recherche",
                                onPressed: () {
                                  controller.isProfileDisponible = false;
                                  Get.delete<CheckAvailability>();
                                  controller.refresh();
                                }),
                          )
                        ],
                      ),
                    ))
        ],
      ),
    );
  }
}
