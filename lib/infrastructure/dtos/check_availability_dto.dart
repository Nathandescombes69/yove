// ignore_for_file: invalid_annotation_target

import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yove/infrastructure/dtos/serialization_normalizer.dart';

part 'check_availability_dto.freezed.dart';
part 'check_availability_dto.g.dart';

@freezed
abstract class CheckAvailabilityDto with _$CheckAvailabilityDto {
  const factory CheckAvailabilityDto({
    @JsonKey(name: 'day_of_week') int? dayOfWeek,
    @JsonKey(
        name: 'start_time',
        fromJson: timeOfDayFromJson,
        toJson: timeOfDayToJson)
    TimeOfDay? startTime,
    @JsonKey(
        name: 'end_time', fromJson: timeOfDayFromJson, toJson: timeOfDayToJson)
    TimeOfDay? endTime,
    @JsonKey(name: 'city') String? city,
    @JsonKey(name: 'service') String? service,
    @JsonKey(name: 'datetime') DateTime? datetime,
  }) = _CheckAvailabilityDto;

  factory CheckAvailabilityDto.fromJson(Map<String, dynamic> json) =>
      _$CheckAvailabilityDtoFromJson(json);
}

extension OnCheckAvailabilityDtoJson on Map<String, dynamic> {
  CheckAvailabilityDto get toCheckAvailabilityDto =>
      CheckAvailabilityDto.fromJson(this);
}

extension OnListCheckAvailabilityDtoJson on List<Map<String, dynamic>> {
  List<CheckAvailabilityDto> get toCheckAvailabilityDtos =>
      map<CheckAvailabilityDto>((e) => e.toCheckAvailabilityDto).toList();
}
