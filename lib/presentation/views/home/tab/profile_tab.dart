import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/import_profile_picture.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/views/home/home_view_controller.dart';

class ProfileTab extends GetView<HomeViewController> {
  ProfileTab({Key? key}) : super(key: key);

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
