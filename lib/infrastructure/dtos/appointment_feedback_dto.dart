// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/infrastructure/dtos/serialization_normalizer.dart';
import 'package:yove/infrastructure/dtos/user_dto.dart';

part 'appointment_feedback_dto.freezed.dart';
part 'appointment_feedback_dto.g.dart';

@freezed
abstract class AppointmentFeedbackDto with _$AppointmentFeedbackDto {
  const factory AppointmentFeedbackDto({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'written_feedback') String? writtenFeedback,
    @JsonKey(name: 'artist_work_rate') double? artistWorkRate,
    @JsonKey(
        name: 'is_appointment_done',
        fromJson: boolNormalizer,
        toJson: toJsonBoolNormalizer)
    bool? isAppointmentDone,
    @JsonKey(name: 'appointment_id') int? appointmentID,
    @JsonKey(name: 'artist_id') int? artistID,
    @JsonKey(name: 'client_id') int? clientID,
    @JsonKey(name: 'client') UserDto? client,
  }) = _AppointmentFeedbackDto;

  factory AppointmentFeedbackDto.fromJson(Map<String, dynamic> json) =>
      _$AppointmentFeedbackDtoFromJson(json);
}

extension OnAppointmentFeedbackDtoJson on Map<String, dynamic> {
  AppointmentFeedbackDto get toAppointmentFeedbackDto =>
      AppointmentFeedbackDto.fromJson(this);
}

extension OnListAppointmentFeedbackDtoJson on List<Map<String, dynamic>> {
  List<AppointmentFeedbackDto> get toAppointmentFeedbackDtos =>
      map<AppointmentFeedbackDto>((e) => e.toAppointmentFeedbackDto).toList();
}
