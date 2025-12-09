// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_feedback_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppointmentFeedbackDto _$AppointmentFeedbackDtoFromJson(
        Map<String, dynamic> json) =>
    _AppointmentFeedbackDto(
      id: (json['id'] as num?)?.toInt(),
      writtenFeedback: json['written_feedback'] as String?,
      artistWorkRate: (json['artist_work_rate'] as num?)?.toDouble(),
      isAppointmentDone: boolNormalizer(json['is_appointment_done']),
      appointmentID: (json['appointment_id'] as num?)?.toInt(),
      artistID: (json['artist_id'] as num?)?.toInt(),
      clientID: (json['client_id'] as num?)?.toInt(),
      client: json['client'] == null
          ? null
          : UserDto.fromJson(json['client'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AppointmentFeedbackDtoToJson(
        _AppointmentFeedbackDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'written_feedback': instance.writtenFeedback,
      'artist_work_rate': instance.artistWorkRate,
      'is_appointment_done': toJsonBoolNormalizer(instance.isAppointmentDone),
      'appointment_id': instance.appointmentID,
      'artist_id': instance.artistID,
      'client_id': instance.clientID,
      'client': instance.client,
    };
