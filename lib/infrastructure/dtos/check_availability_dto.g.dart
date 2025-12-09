// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_availability_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CheckAvailabilityDto _$CheckAvailabilityDtoFromJson(
        Map<String, dynamic> json) =>
    _CheckAvailabilityDto(
      dayOfWeek: (json['day_of_week'] as num?)?.toInt(),
      startTime: timeOfDayFromJson(json['start_time'] as String?),
      endTime: timeOfDayFromJson(json['end_time'] as String?),
      city: json['city'] as String?,
      service: json['service'] as String?,
      datetime: json['datetime'] == null
          ? null
          : DateTime.parse(json['datetime'] as String),
    );

Map<String, dynamic> _$CheckAvailabilityDtoToJson(
        _CheckAvailabilityDto instance) =>
    <String, dynamic>{
      'day_of_week': instance.dayOfWeek,
      'start_time': timeOfDayToJson(instance.startTime),
      'end_time': timeOfDayToJson(instance.endTime),
      'city': instance.city,
      'service': instance.service,
      'datetime': instance.datetime?.toIso8601String(),
    };
