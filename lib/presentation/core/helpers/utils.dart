import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/presentation/core/styles/styles.dart';

snackBarSuccess(String msg) {
  Get.snackbar(
    "Succès !", msg,
    padding: const EdgeInsets.only(left: 30, top: 15, bottom: 15),
    // backgroundColor: Colors.white,
    borderColor: kGreenStatus,
    borderWidth: 2,
    backgroundColor: Colors.white,
    icon: const Padding(
      padding: EdgeInsets.only(left: 10),
      child: Icon(
        Icons.check_circle,
        color: kGreenStatus,
        size: 40,
      ),
    ),
    borderRadius: 15,
  );
}

snackBarError(msg) {
  Get.snackbar("Erreur", msg,
      padding: const EdgeInsets.only(left: 30, top: 15, bottom: 15),
      // backgroundColor: Colors.white,
      borderColor: kRedStatus,
      borderWidth: 2,
      backgroundColor: Colors.white,
      icon: const Padding(
        padding: EdgeInsets.only(left: 10),
        child: Icon(
          Icons.check_circle,
          color: kRedStatus,
          size: 40,
        ),
      ),
      borderRadius: 15);
}
