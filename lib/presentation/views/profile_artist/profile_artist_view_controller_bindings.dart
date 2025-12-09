import 'package:yove/domain/feature/appointment_feedback/controller/appointment_feedback_controller.dart';
import 'package:yove/domain/feature/chat/controller/chat_controller.dart';
import 'package:yove/domain/feature/user/controller/user_controller.dart';
import 'package:yove/infrastructure/api/rest_api_client.dart';
import 'package:get/get.dart';
import 'package:yove/infrastructure/repositories/appointment_feedback_repository.dart';
import 'package:yove/infrastructure/repositories/chat_repository.dart';
import 'package:yove/infrastructure/repositories/user_repository.dart';
import 'package:yove/presentation/views/profile_artist/profile_artist_view_controller.dart';

class ProfileArtistViewControllerBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => ProfileArtistViewController(
        userController: Get.put(
          UserController(
            userRepository:
                UserRepository(client: Get.find<RestApiClient>().client),
          ),
        ),
        chatController: Get.put(
          ChatController(
            chatRepository:
                ChatRepository(client: Get.find<RestApiClient>().client),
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
