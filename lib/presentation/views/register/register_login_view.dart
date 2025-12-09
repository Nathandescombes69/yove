import 'package:country_picker/country_picker.dart';
import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/presentation/core/widgets/n_textformfield.dart';
import 'package:yove/presentation/core/widgets/n_textformfield_country.dart';
import 'package:yove/presentation/navigation/routes.dart';
import 'package:yove/presentation/views/register/widget/yes_no_selector.dart';
import 'register_login_view_controller.dart';

class RegisterLoginView extends GetView<RegisterLoginViewController> {
  RegisterLoginView() : super();

  @override
  Widget build(BuildContext context) {
    return controller.obx((state) => _buildContent(context));
  }

  Widget _buildContent(BuildContext context) {
    return controller.obx(
      (state) => SafeArea(
        child: Scaffold(
          backgroundColor: kBackgroundColor,
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsetsGeometry.only(left: 32, right: 32, bottom: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    "Inscription",
                    style: kTitleStyle,
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  NTextFormField(
                    placeholder: "Prénom",
                    textEditingController: controller.prenomController,
                  ),
                  NTextFormField(
                    placeholder: "Nom",
                    textEditingController: controller.nomController,
                  ),
                  NTextFormField(
                    placeholder: "Email",
                    textEditingController: controller.mailRegisterController,
                  ),
                  NTextFormField(
                    obscureText: true,
                    placeholder: "Mot de passe",
                    textEditingController:
                        controller.passwordRegisterController,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(0.1), // Couleur de l’ombre
                          blurRadius: 8, // Adoucit l’ombre
                          offset: Offset(0, 4), // Décalage vertical
                        ),
                      ],
                    ),
                    child: DropdownButtonFormField<String>(
                      initialValue: controller.selectedGender,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        focusColor: Colors.white,
                        labelText: 'Genre',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      items: controller.genders.map((gender) {
                        return DropdownMenuItem(
                          value: gender,
                          child: Text(gender),
                        );
                      }).toList(),
                      onChanged: (value) {
                        controller.selectedGender = value;
                      },
                    ),
                  ),
                  // NTextFormField(
                  //   placeholder: "genre",
                  //   textEditingController: controller.genderController,
                  // ),
                  NTextFormFieldCountry(
                    textEditingController: controller.countryController,
                  ),
                  NTextFormField(
                    placeholder: "Ville",
                    textEditingController: controller.cityController,
                  ),
                  NTextFormField(
                    placeholder: "Adresse",
                    textEditingController: controller.addresseController,
                  ),
                  NTextFormField(
                    placeholder: "numéro de téléphone",
                    textEditingController: controller.phoneNumberController,
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    "Je suis coiffeur:",
                    style: kTitleTwoStyle.copyWith(fontWeight: FontWeight.bold),
                  ),
                  YesNoSelector(
                      value: controller.isArtist,
                      onChanged: (val) {
                        controller.isArtist = val;
                        controller.refresh();
                      },
                      kPrimary: kPrimary),
                  // NTextFormField(
                  //   placeholder: "pays",
                  //   textEditingController: controller.countryController,
                  // ),
                  SizedBox(
                    height: 5,
                  ),
                  Container(
                    width: Get.width,
                    child: NButton(
                        backgroundColor: kPrimary,
                        titleText: "S'inscrire",
                        onPressed: () async {
                          await controller.register();
                        }),
                  ),
                  GestureDetector(
                    child: Text(
                      "Vous avez déjà un compte ? Se connecter",
                      style: kTextSmallStyle,
                    ),
                    onTap: () {
                      Get.offAndToNamed(Routes.LOGIN);
                    },
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
