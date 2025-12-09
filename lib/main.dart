import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:yove/domain/feature/user/controller/user_controller.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/firebase_options.dart';
import 'package:yove/infrastructure/api/rest_api_interceptor.dart';
import 'package:yove/infrastructure/repositories/user_repository.dart';
import 'package:yove/presentation/core/styles/theme_datas.dart';
import 'package:yove/presentation/core/translations/localization_service.dart';
import 'package:yove/presentation/navigation/navigation.dart';
import 'package:yove/presentation/navigation/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'infrastructure/api/rest_api_client.dart';

// import 'package:flutter_localizations/flutter_localizations.dart';

String initialRoute = Routes.initialRoute;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initServices();

  // String initialRoute = Routes.initialRoute;
  runApp(
    GetMaterialApp(
      title: 'Yove',
      initialRoute: initialRoute,
      getPages: Nav.routes,
      theme: XThemeData.light(),
      darkTheme: XThemeData.dark(),
      themeMode: ThemeMode.light,
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      locale: Locale('fr', 'FR'),
      supportedLocales: const <Locale>[
        Locale('fr', 'FR'),
        Locale('en', 'US'),
      ],
      fallbackLocale: Locale('fr', 'FR'),
      translations: LocalizationService(),
    ),
  );
}

Future<void> initServices() async {
  /// Here is where you put get_storage, hive, shared_pref initialization.
  /// or moor connection, or whatever that's async.
  await GetStorage.init();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  await requestNotificationPermission();
  // initialRoute = Routes.REGISTER;

  Get.put(
    RestApiClient(
      restApiInterceptor: Get.put(
        RestApiInterceptor(),
      ),
    ),
    permanent: true,
  );

  Get.put(
    UserController(
      userRepository: Get.put(
        UserRepository(client: Get.find<RestApiClient>().client),
        permanent: true,
      ),
    ),
    permanent: true,
  );

  final box = GetStorage();

  String jwtExist = box.read("jwt") ?? "";

  print(jwtExist);

  try {
    if (jwtExist.isNotEmpty) {
      UserController userController = Get.find<UserController>();

      await userController.me().then(
        (value) {
          if (value == null || value.email == null) {
            initialRoute = Routes.LOGIN;
          } else {
            print("HERE");
            Get.put<User>(value, permanent: true);
          }
        },
      );
    } else {
      initialRoute = Routes.LOGIN;
    }
  } catch (e) {
    initialRoute = Routes.LOGIN;
  }

  print('All services started !');
}

// Handler pour les notifications reçues quand l'app est fermée
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('Message reçu en background: ${message.messageId}');
}

Future<void> requestNotificationPermission() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );

  print('Permission notification: ${settings.authorizationStatus}');
}
