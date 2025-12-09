import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/presentation/navigation/routes.dart';

class ArtistMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    // Vérifier que l'utilisateur est connecté

    if (!Get.isRegistered<User>()) {
      return RouteSettings(name: Routes.LOGIN, arguments: route);
    }

    // Vérifier que l'utilisateur est bien un artiste
    final user = Get.find<User>();
    if (user.isArtist != true) {
      // Rediriger vers l'accueil utilisateur
      return RouteSettings(name: Routes.HOME);
    }

    // Tout est ok
    return null;
  }
}
