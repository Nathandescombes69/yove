import 'dart:typed_data';

import 'package:yove/domain/feature/availability/controller/availability_controller.dart';
import 'package:yove/domain/feature/availability/entities/availability.dart';
import 'package:yove/domain/feature/service/controller/service_controller.dart';
import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/domain/feature/user/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/infrastructure/exceptions/ApiException.dart';
import 'package:yove/presentation/core/helpers/utils.dart';
import 'package:yove/presentation/navigation/routes.dart';
import 'package:yove/presentation/views/register/widget/bottom_sheet_register.dart';

class RegisterLoginViewController extends GetxController
    with StateMixin, GetSingleTickerProviderStateMixin {
  final UserController userController;
  final ServiceController serviceController;
  final AvailabilityController availabilityController;

  RegisterLoginViewController(
      {required this.userController,
      required this.serviceController,
      required this.availabilityController});

  // Formfield Register Controller
  TextEditingController mailRegisterController = TextEditingController();
  TextEditingController passwordRegisterController = TextEditingController();
  TextEditingController prenomController = TextEditingController();
  TextEditingController nomController = TextEditingController();
  TextEditingController addresseController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController genderController = TextEditingController();

  final List<String> genders = [
    'Masculin',
    'Féminin',
    'Autre',
  ];

  String? selectedGender;

  late TabController tabController;

  bool isArtist = false;

  @override
  void onInit() async {
    change(null, status: RxStatus.loading());

    tabController = TabController(length: 3, vsync: this);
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

  Future register() async {
    // userController
    //     ?.login("password", "nathan.descombes@live.fr")
    //     .then((value) => value.fold((l) {}, (r) {
    //           Get.toNamed(Routes.HOME);
    //         }));

    try {
      User? user = await userController.register(
        User(
          firstName: prenomController.text,
          lastName: nomController.text,
          email: mailRegisterController.text,
          password: passwordRegisterController.text,
          address: addresseController.text + ", " + cityController.text,
          country: countryController.text,
          gender: selectedGender,
          phoneNumber: phoneNumberController.text,
          isArtist: isArtist,
        ),
      );

      print(user);

      if (user != null) {
        await Get.put<User>(user, permanent: true);

        await Get.bottomSheet(BottomSheetRegisterView(),
            isDismissible: false, isScrollControlled: true, enableDrag: false);
        // Get.offAllNamed(Routes.HOME);
      }
    } catch (e) {
      if (e is ApiException) {
        snackBarError(e.message);
      } else {
        snackBarError("Erreur lors de l'inscription, réessayez plus tard");
      }
    }
    // Get.toNamed(Routes.REGISTER);
  }

  Future submitServices(List<Service> services) async {
    String message = await serviceController.createMassService(services);
    snackBarSuccess(message);
    Get.back();
    Get.offAllNamed(Routes.HOME);
  }

  Future submitAvailabilities(List<Availability> availabilities) async {
    String message =
        await availabilityController.createMassAvailabilities(availabilities);
    snackBarSuccess(message);
    tabController.index++;
  }

  Future submitPhoto(Uint8List fileByte, String fileName) async {
    String message = await userController.uploadPhoto(fileByte, fileName);

    if (Get.find<User>().isArtist ?? false) {
      tabController.index++;
    } else {
      Get.back();
      Get.offAllNamed(Routes.HOME);
    }

    snackBarSuccess(message);
  }
}

class TypeDropdown {
  int id;
  String value;

  TypeDropdown(this.id, this.value);
}
