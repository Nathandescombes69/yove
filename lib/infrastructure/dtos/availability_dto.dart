// ignore_for_file: invalid_annotation_target

import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yove/infrastructure/dtos/serialization_normalizer.dart';

part 'availability_dto.freezed.dart';
part 'availability_dto.g.dart';

@freezed
abstract class AvailabilityDto with _$AvailabilityDto {
  const factory AvailabilityDto({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'day_of_week') int? dayOfWeek,
    @JsonKey(
        name: 'start_time',
        fromJson: timeOfDayFromJson,
        toJson: timeOfDayToJson)
    TimeOfDay? startTime,
    @JsonKey(
        name: 'end_time', fromJson: timeOfDayFromJson, toJson: timeOfDayToJson)
    TimeOfDay? endTime,
  }) = _AvailabilityDto;

  factory AvailabilityDto.fromJson(Map<String, dynamic> json) =>
      _$AvailabilityDtoFromJson(json);
}

extension OnAvailabilityDtoJson on Map<String, dynamic> {
  AvailabilityDto get toAvailabilityDto => AvailabilityDto.fromJson(this);
}

extension OnListAvailabilityDtoJson on List<Map<String, dynamic>> {
  List<AvailabilityDto> get toAvailabilityDtos =>
      map<AvailabilityDto>((e) => e.toAvailabilityDto).toList();
}
