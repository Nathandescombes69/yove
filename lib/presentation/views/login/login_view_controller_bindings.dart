import 'package:yove/domain/feature/user/controller/user_controller.dart';
import 'package:yove/infrastructure/api/rest_api_client.dart';
import 'package:get/get.dart';
import 'package:yove/infrastructure/repositories/user_repository.dart';
import 'login_view_controller.dart';

class LoginViewControllerBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => LoginViewController(
        userController: Get.put(
          UserController(
            userRepository:
                UserRepository(client: Get.find<RestApiClient>().client),
          ),
        ),
      ),
    );
  }
}
