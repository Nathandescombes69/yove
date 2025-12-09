import 'package:flutter/material.dart';

import '../../../../infrastructure/dtos/availability_dto.dart';

class Availability {
  int? id;
  int? dayOfWeek;
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  Availability({
    this.id,
    this.dayOfWeek,
    this.startTime,
    this.endTime,
  });

  @override
  String toString() {
    return """
    id => $id,
    dayOfWeek => $dayOfWeek
    startTime => $startTime
     endTime => $endTime
    """;
  }
}

extension OnAvailability on Availability {
  Availability copyWith({
    int? id,
    int? dayOfWeek,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
  }) {
    return Availability(
      id: id ?? this.id,
      dayOfWeek: dayOfWeek ?? this.dayOfWeek,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
    );
  }

  AvailabilityDto get toDto {
    return AvailabilityDto(
      id: id,
      dayOfWeek: dayOfWeek,
      startTime: startTime,
      endTime: endTime,
    );
  }
}

extension OnListAvailability on List<Availability> {
  List<AvailabilityDto> get toDto {
    List<AvailabilityDto> list = [];
    forEach((entity) => list.add(entity.toDto));
    return list;
  }
}

extension OnListAvailabilityDto on List<AvailabilityDto> {
  List<Availability> get toEntity {
    List<Availability> list = [];
    forEach((dto) => list.add(dto.toEntity));
    return list;
  }
}

extension OnAvailabilityDto on AvailabilityDto {
  Availability get toEntity {
    return Availability(
      id: id,
      dayOfWeek: dayOfWeek,
      startTime: startTime,
      endTime: endTime,
    );
  }
}
