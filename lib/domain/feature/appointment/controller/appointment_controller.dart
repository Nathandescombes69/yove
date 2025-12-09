import 'package:yove/domain/feature/appointment/entities/appointment.dart';
import 'package:yove/domain/feature/chat/entities/chat.dart';
import 'package:yove/infrastructure/repositories/appointment_repository.dart';
import 'package:yove/infrastructure/repositories/chat_repository.dart';

class AppointmentController {
  final AppointmentRepository appointmentRepository;

  AppointmentController({
    required this.appointmentRepository,
  });

  Future<String> create(Appointment appointment) async {
    return (await appointmentRepository.createAppointment(appointment.toDto));
  }

  Future<List<Appointment>> index() async {
    return (await appointmentRepository.index()).toEntity;
  }

  // Future<Chat> getOneById(int id) async {
  //   return (await chatRepository.getOneById(id)).toEntity;
  // }
}
