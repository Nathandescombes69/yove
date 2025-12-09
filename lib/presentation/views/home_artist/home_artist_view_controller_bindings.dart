import 'package:yove/domain/feature/appointment/controller/appointment_controller.dart';
import 'package:yove/domain/feature/appointment_feedback/controller/appointment_feedback_controller.dart';
import 'package:yove/domain/feature/availability/controller/availability_controller.dart';
import 'package:yove/domain/feature/chat/controller/chat_controller.dart';
import 'package:yove/domain/feature/service/controller/service_controller.dart';
import 'package:yove/domain/feature/user/controller/user_controller.dart';
import 'package:yove/infrastructure/api/rest_api_client.dart';
import 'package:get/get.dart';
import 'package:yove/infrastructure/repositories/Service_repository.dart';
import 'package:yove/infrastructure/repositories/appointment_feedback_repository.dart';
import 'package:yove/infrastructure/repositories/appointment_repository.dart';
import 'package:yove/infrastructure/repositories/availability_repository.dart';
import 'package:yove/infrastructure/repositories/chat_repository.dart';
import 'package:yove/infrastructure/repositories/user_repository.dart';
import 'package:yove/presentation/views/home_artist/home_artist_view_controller.dart';

class HomeArtistViewControllerBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => HomeArtistViewController(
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
        chatController: Get.put(
          ChatController(
            chatRepository:
                ChatRepository(client: Get.find<RestApiClient>().client),
          ),
        ),
        appointmentController: Get.put(
          AppointmentController(
            appointmentRepository:
                AppointmentRepository(client: Get.find<RestApiClient>().client),
          ),
        ),
        feedbackController: Get.put(
          AppointmentFeedbackController(
            appointmentFeedbackRepository: AppointmentFeedbackRepository(
                client: Get.find<RestApiClient>().client),
          ),
        ),
      ),
    );
  }
}
