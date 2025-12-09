import 'package:yove/presentation/core/styles/styles.dart';
import 'package:yove/presentation/core/widgets/create_service.dart';
import 'package:yove/presentation/core/widgets/import_profile_picture.dart';
import 'package:yove/presentation/core/widgets/n_button.dart';
import 'package:yove/presentation/core/widgets/n_textformfield.dart';
import 'package:yove/presentation/navigation/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'login_view_controller.dart';

class LoginView extends GetView<LoginViewController> {
  LoginView() : super();

  @override
  Widget build(BuildContext context) {
    return controller.obx((state) => _buildContent(context));
  }

  Widget _buildContent(BuildContext context) {
    return controller.obx(
      (state) => Scaffold(
        backgroundColor: kBackgroundColor,
        body: Padding(
          padding: EdgeInsetsGeometry.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              SizedBox(
                height: 10,
              ),
              Text(
                "Connexion",
                style: kTitleStyle,
              ),
              SizedBox(
                height: 5,
              ),
              NTextFormField(
                placeholder: "Email",
                textEditingController: controller.mailController,
              ),
              NTextFormField(
                obscureText: true,
                placeholder: "Mot de passe",
                textEditingController: controller.passwordController,
              ),
              SizedBox(
                height: 5,
              ),
              Container(
                width: Get.width,
                child: NButton(
                    backgroundColor: kPrimary,
                    titleText: "Se connecter",
                    onPressed: () async {
                      await controller.login();
                    }),
              ),
              GestureDetector(
                child: Text(
                  "Vous n'avez pas encore de compte ? Inscrivez-vous",
                  style: kTextSmallStyle,
                  textAlign: TextAlign.center,
                ),
                onTap: () {
                  Get.offAndToNamed(Routes.REGISTER);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
