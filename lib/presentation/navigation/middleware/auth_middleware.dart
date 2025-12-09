import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/presentation/navigation/routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    if (Get.isRegistered<User>()) {
      return null;
    } else {
      return RouteSettings(name: Routes.LOGIN, arguments: route);
    }
  }

  // @override
  // GetPage onPageCalled(GetPage? page) {
  //   return authController.username != null
  //       ? page.copyWith(parameter: {'user': authController.username})
  //       : page;
  // }'

  // @override
  // List<Bindings> onBindingsStart(List<Bindings> bindings) {
  //   // This function will be called right before the Bindings are initialize,
  //   // then bindings is null
  //   bindings = [OtherBinding()];
  //   return bindings;
  // }

  // @override
  // GetPageBuilder onPageBuildStart(GetPageBuilder page) {
  //   return page;
  // }

  @override
  Widget onPageBuilt(Widget page) {
    debugPrint('Widget ${page.toStringShort()} will be showed');
    return page;
  }

  @override
  void onPageDispose() {
    debugPrint('PageDisposed');
  }
}
