import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/presentation/navigation/routes.dart';

class UserMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    // Vérifier que l'utilisateur est connecté
    print("LA");
    if (!Get.isRegistered<User>()) {
      return RouteSettings(name: Routes.LOGIN, arguments: route);
    }

    // Vérifier que l'utilisateur n'est pas un artiste
    final user = Get.find<User>();
    if (user.isArtist == true) {
      // Rediriger vers l'accueil artiste
      return RouteSettings(name: Routes.HOMEARTIST);
    }

    // Tout est ok, laisser passer
    return null;
  }
}
