import 'package:yove/domain/feature/appointment_feedback/entities/appointment_feedback.dart';
import 'package:yove/infrastructure/repositories/appointment_feedback_repository.dart';

class AppointmentFeedbackController {
  final AppointmentFeedbackRepository appointmentFeedbackRepository;

  AppointmentFeedbackController({
    required this.appointmentFeedbackRepository,
  });

  Future<String> create(AppointmentFeedback appointmentFeedback) async {
    return (await appointmentFeedbackRepository
        .createAppointmentFeedback(appointmentFeedback.toDto));
  }

  Future<List<AppointmentFeedback>> index(int artistId) async {
    return (await appointmentFeedbackRepository.index(artistId)).toEntity;
  }

  // Future<Chat> getOneById(int id) async {
  //   return (await chatRepository.getOneById(id)).toEntity;
  // }
}
