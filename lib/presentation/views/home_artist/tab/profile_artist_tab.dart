import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/import_profile_picture.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/core/widgets/update_availabilities.dart';
import 'package:yove/presentation/core/widgets/update_service.dart';
import 'package:yove/presentation/views/home/home_view_controller.dart';
import 'package:yove/presentation/views/home_artist/home_artist_view_controller.dart';
import 'package:yove/presentation/views/profile_artist/widget/feedback_widget.dart';

class ProfileArtistTab extends GetView<HomeArtistViewController> {
  ProfileArtistTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.fromLTRB(32, 16, 32, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                  child: Stack(
                children: [
                  // Image de profil
                  Container(
                    height: 150,
                    width: 150,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(
                          Get.find<User>().profilePicture ?? "",
                        ),
                      ),
                    ),
                    margin: EdgeInsets.only(top: 20, bottom: 20),
                  ),

                  // Icône crayon
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: GestureDetector(
                      onTap: () async {
                        await Get.bottomSheet(
                            Padding(
                              padding: EdgeInsetsGeometry.only(
                                  top: Get.mediaQuery.padding.top),
                              child: ImportProfilePicture(
                                onSubmit: (fileByte, fileName) async {
                                  if (fileByte != null && fileName != null)
                                    await controller.submitPhoto(
                                        fileByte, fileName);
                                },
                                withClose: true,
                              ),
                            ),
                            isDismissible: false,
                            isScrollControlled: true,
                            enableDrag: false);
                      },
                      child: Container(
                        height: 35,
                        width: 35,
                        decoration: BoxDecoration(
                          color: kPrimary, // couleur de fond du crayon
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              )),
              SizedBox(
                height: 15,
              ),
              itemProfile("Nom", Get.find<User>().lastName ?? ""),
              SizedBox(
                height: 15,
              ),
              itemProfile("Prenom", Get.find<User>().firstName ?? ""),
              SizedBox(
                height: 15,
              ),
              itemProfile("Email", Get.find<User>().email ?? ""),
              SizedBox(
                height: 15,
              ),
              itemProfile(
                  "Numéro de téléphone", Get.find<User>().phoneNumber ?? ""),
              SizedBox(
                height: 15,
              ),
              itemProfile("Adresse", Get.find<User>().address ?? ""),
              SizedBox(
                height: 15,
              ),
              itemProfile("Genre", Get.find<User>().gender ?? ""),
              SizedBox(
                height: 15,
              ),
              itemProfile("Pays", Get.find<User>().country ?? ""),
              SizedBox(
                height: 25,
              ),
              Divider(
                thickness: 1,
                indent: 40,
                endIndent: 40,
              ),
              SizedBox(
                height: 20,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Services proposés",
                  style: kTitleStyle.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              if (Get.find<User>().services != null &&
                  Get.find<User>().services!.isNotEmpty) ...[
                ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: Get.find<User>().services?.length,
                    itemBuilder: (ctx, i) => Container(
                          margin: EdgeInsets.only(top: 10),
                          padding:
                              EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8)),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: Text(
                                  Get.find<User>().services![i].serviceName!,
                                  style: kTitleTwoStyle,
                                ),
                              ),
                              Expanded(
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    "${Get.find<User>().services![i].price.toString()}€",
                                    style: kTitleTwoStyle,
                                  ),
                                ),
                              )
                            ],
                          ),
                        )),
              ] else
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Center(
                    child: Text(
                      "Aucun service",
                      style: kTitleTwoStyle,
                    ),
                  ),
                ),
              SizedBox(
                height: 15,
              ),
              Center(
                child: NButton(
                    backgroundColor: kPrimary,
                    titleText: "Modifier",
                    onPressed: () async {
                      await Get.bottomSheet(
                              UpdateService(
                                  serviceController:
                                      controller.serviceController,
                                  services: Get.find<User>().services ?? []),
                              isScrollControlled: true)
                          .then((val) {
                        controller.refreshData();
                        controller.refresh();
                      });
                    }),
              ),
              SizedBox(
                height: 20,
              ),
              Divider(
                thickness: 1,
                indent: 40,
                endIndent: 40,
              ),
              SizedBox(
                height: 20,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Avis (${controller.appointmentFeedback.length})",
                  style: kTitleStyle.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: controller.appointmentFeedback.length,
                  itemBuilder: (ctx, i) => FeedbackWidget(
                        appointmentFeedback: controller.appointmentFeedback[i],
                      )),
              SizedBox(
                height: 20,
              ),
              Divider(
                thickness: 1,
                indent: 40,
                endIndent: 40,
              ),
              SizedBox(
                height: 20,
              ),
              Center(
                child: NButton(
                    backgroundColor: kPrimary,
                    titleText: "Mes disponibilités",
                    onPressed: () async {
                      Get.bottomSheet(
                          UpdateAvailabilities(
                            initialAvailabilities:
                                Get.find<User>().availabilities ?? [],
                            onSubmit: (availabilities) async {
                              await controller
                                  .submitAvailabilities(availabilities);
                            },
                          ),
                          isScrollControlled: true);
                    }),
              ),
              SizedBox(
                height: 25,
              ),
              Center(
                child: NButton(
                    backgroundColor: kPrimary,
                    titleText: "Se déconnecter",
                    onPressed: () async {
                      await controller.logout();
                    }),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget itemProfile(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: kTitleTwoStyle.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(
          value,
          style: kTextStyle,
        )
      ],
    );
  }
}
