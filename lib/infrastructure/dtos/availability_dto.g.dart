// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'availability_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AvailabilityDto _$AvailabilityDtoFromJson(Map<String, dynamic> json) =>
    _AvailabilityDto(
      id: (json['id'] as num?)?.toInt(),
      dayOfWeek: (json['day_of_week'] as num?)?.toInt(),
      startTime: timeOfDayFromJson(json['start_time'] as String?),
      endTime: timeOfDayFromJson(json['end_time'] as String?),
    );

Map<String, dynamic> _$AvailabilityDtoToJson(_AvailabilityDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'day_of_week': instance.dayOfWeek,
      'start_time': timeOfDayToJson(instance.startTime),
      'end_time': timeOfDayToJson(instance.endTime),
    };
