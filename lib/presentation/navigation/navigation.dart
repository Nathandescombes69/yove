import 'package:yove/presentation/navigation/middleware/artist_middleware.dart';
import 'package:yove/presentation/navigation/middleware/auth_middleware.dart';
import 'package:yove/presentation/navigation/middleware/redirect_home_middleware.dart';
import 'package:yove/presentation/navigation/middleware/user_middleware.dart';
import 'package:yove/presentation/views/home/home_view.dart';
import 'package:yove/presentation/views/home/home_view_controller_bindings.dart';
import 'package:yove/presentation/views/home_artist/home_artist_view.dart';
import 'package:yove/presentation/views/home_artist/home_artist_view_controller_bindings.dart';
import 'package:yove/presentation/views/login/login_view.dart';
import 'package:yove/presentation/views/login/login_view_controller_bindings.dart';
import 'package:yove/presentation/views/message/message_view.dart';
import 'package:yove/presentation/views/message/message_view_controller_bindings.dart';
import 'package:yove/presentation/views/profile_artist/profile_artist_view.dart';
import 'package:yove/presentation/views/profile_artist/profile_artist_view_controller_bindings.dart';
import 'package:yove/presentation/views/register/register_login_view.dart';
import 'package:yove/presentation/views/register/register_login_view_controller_bindings.dart';
import 'package:get/get.dart';
import 'routes.dart';

class Nav {
  static List<GetPage> routes = [
    /// REVIEW [Mobile & Web] routes
    GetPage(
        name: Routes.LOGIN,
        page: () => LoginView(),
        binding: LoginViewControllerBindings(),
        middlewares: [RedirectHomeMiddleware()]),
    GetPage(
        name: Routes.REGISTER,
        page: () => RegisterLoginView(),
        binding: RegisterLoginViewControllerBindings(),
        middlewares: [RedirectHomeMiddleware()]),
    GetPage(
        name: Routes.HOME,
        page: () => HomeView(),
        binding: HomeViewControllerBindings(),
        middlewares: [AuthMiddleware(), UserMiddleware()]),
    GetPage(
        name: Routes.HOMEARTIST,
        page: () => HomeArtistView(),
        binding: HomeArtistViewControllerBindings(),
        middlewares: [AuthMiddleware(), ArtistMiddleware()]),
    GetPage(
      name: Routes.PROFILEARTIST + "/:id",
      page: () => ProfileArtistView(),
      binding: ProfileArtistViewControllerBindings(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: Routes.CHAT + "/:id",
      page: () => MessageView(),
      binding: MessageViewControllerBindings(),
      middlewares: [AuthMiddleware()],
    ),
  ];
}
