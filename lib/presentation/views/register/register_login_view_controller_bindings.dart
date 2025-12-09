import 'package:yove/domain/feature/availability/controller/availability_controller.dart';
import 'package:yove/domain/feature/service/controller/service_controller.dart';
import 'package:yove/domain/feature/user/controller/user_controller.dart';
import 'package:yove/infrastructure/api/rest_api_client.dart';
import 'package:get/get.dart';
import 'package:yove/infrastructure/repositories/Service_repository.dart';
import 'package:yove/infrastructure/repositories/availability_repository.dart';
import 'package:yove/infrastructure/repositories/user_repository.dart';
import 'register_login_view_controller.dart';

class RegisterLoginViewControllerBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => RegisterLoginViewController(
        userController: Get.put(
          UserController(
            userRepository:
                UserRepository(client: Get.find<RestApiClient>().client),
          ),
        ),
        serviceController: Get.put(
          ServiceController(
            serviceRepository:
                ServiceRepository(client: Get.find<RestApiClient>().client),
          ),
        ),
        availabilityController: Get.put(
          AvailabilityController(
            availabilityRepository: AvailabilityRepository(
                client: Get.find<RestApiClient>().client),
          ),
        ),
      ),
    );
  }
}
