import 'package:yove/domain/feature/user/entities/user.dart';

import '../../../../infrastructure/dtos/appointment_feedback_dto.dart';

class AppointmentFeedback {
  int? id;
  String? writtenFeedback;
  double? artistWorkRate;
  bool? isAppointmentDone;
  int? appointmentID;
  int? artistID;
  int? clientID;
  User? client;
  AppointmentFeedback({
    this.id,
    this.writtenFeedback,
    this.artistWorkRate,
    this.isAppointmentDone,
    this.appointmentID,
    this.artistID,
    this.clientID,
    this.client,
  });
}

extension OnAppointmentFeedback on AppointmentFeedback {
  AppointmentFeedback copyWith({
    int? id,
    String? writtenFeedback,
    double? artistWorkRate,
    bool? isAppointmentDone,
    int? appointmentID,
    int? artistID,
    int? clientID,
    User? client,
  }) {
    return AppointmentFeedback(
      id: id ?? this.id,
      writtenFeedback: writtenFeedback ?? this.writtenFeedback,
      artistWorkRate: artistWorkRate ?? this.artistWorkRate,
      isAppointmentDone: isAppointmentDone ?? this.isAppointmentDone,
      appointmentID: appointmentID ?? this.appointmentID,
      artistID: artistID ?? this.artistID,
      clientID: clientID ?? this.clientID,
      client: client ?? this.client,
    );
  }

  AppointmentFeedbackDto get toDto {
    return AppointmentFeedbackDto(
      id: id,
      writtenFeedback: writtenFeedback,
      artistWorkRate: artistWorkRate,
      isAppointmentDone: isAppointmentDone,
      appointmentID: appointmentID,
      artistID: artistID,
      clientID: clientID,
      client: client?.toDto,
    );
  }
}

extension OnListAppointmentFeedback on List<AppointmentFeedback> {
  List<AppointmentFeedbackDto> get toDto {
    List<AppointmentFeedbackDto> list = [];
    forEach((entity) => list.add(entity.toDto));
    return list;
  }
}

extension OnListAppointmentFeedbackDto on List<AppointmentFeedbackDto> {
  List<AppointmentFeedback> get toEntity {
    List<AppointmentFeedback> list = [];
    forEach((dto) => list.add(dto.toEntity));
    return list;
  }
}

extension OnAppointmentFeedbackDto on AppointmentFeedbackDto {
  AppointmentFeedback get toEntity {
    return AppointmentFeedback(
      id: id,
      writtenFeedback: writtenFeedback,
      artistWorkRate: artistWorkRate,
      isAppointmentDone: isAppointmentDone,
      appointmentID: appointmentID,
      artistID: artistID,
      clientID: clientID,
      client: client?.toEntity,
    );
  }
}
