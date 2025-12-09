// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yove/domain/feature/user/entities/user.dart';
import 'package:yove/infrastructure/dtos/serialization_normalizer.dart';
import 'package:yove/infrastructure/dtos/service_dto.dart';
import 'package:yove/infrastructure/dtos/user_dto.dart';

part 'appointment_dto.freezed.dart';
part 'appointment_dto.g.dart';

@freezed
abstract class AppointmentDto with _$AppointmentDto {
  const factory AppointmentDto({
    @JsonKey(name: 'overall_price') double? overallPrice,
    @JsonKey(name: 'artist_commission') double? artistCommission,
    @JsonKey(name: 'internal_commission') double? internalCommission,
    @JsonKey(name: 'estimated_duration') int? estimatedDuration,
    @JsonKey(name: 'expires_at') DateTime? expiresAt,
    @JsonKey(name: 'artist_id') int? artistId,
    @JsonKey(name: 'client_id') int? clientId,
    @JsonKey(name: 'service_id') int? serviceId,
    @JsonKey(name: 'feedback_id') int? feedbackId,
    @JsonKey(name: 'chat_id') int? chatID,
    @JsonKey(name: 'date', toJson: dateToJson, fromJson: dateFromJson)
    DateTime? date,
    @JsonKey(name: 'artist') UserDto? artist,
    @JsonKey(name: 'client') UserDto? client,
    @JsonKey(name: 'service') ServiceDto? service,
  }) = _AppointmentDto;

  factory AppointmentDto.fromJson(Map<String, dynamic> json) =>
      _$AppointmentDtoFromJson(json);
}

extension OnAppointmentDtoJson on Map<String, dynamic> {
  AppointmentDto get toAppointmentDto => AppointmentDto.fromJson(this);
}

extension OnListAppointmentDtoJson on List<Map<String, dynamic>> {
  List<AppointmentDto> get toAppointmentDtos =>
      map<AppointmentDto>((e) => e.toAppointmentDto).toList();
}
