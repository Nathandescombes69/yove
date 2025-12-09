import 'package:flutter/material.dart';

import '../../../../infrastructure/dtos/check_availability_dto.dart';

class CheckAvailability {
  int? dayOfWeek;
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  String? city;
  String? service;
  DateTime? datetime;
  CheckAvailability({
    this.dayOfWeek,
    this.startTime,
    this.endTime,
    this.city,
    this.service,
    this.datetime,
  });

  @override
  String toString() {
    return """
    id => $dayOfWeek
    startTime => $startTime
    endTime => $endTime
    city => $city
    service => $service
    datetime => $datetime
    """;
  }
}

extension OnCheckAvailability on CheckAvailability {
  CheckAvailability copyWith({
    int? dayOfWeek,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
    String? city,
    String? service,
    DateTime? datetime,
  }) {
    return CheckAvailability(
      dayOfWeek: dayOfWeek ?? this.dayOfWeek,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      city: city ?? this.city,
      service: service ?? this.service,
      datetime: datetime ?? this.datetime,
    );
  }

  CheckAvailabilityDto get toDto {
    return CheckAvailabilityDto(
      dayOfWeek: dayOfWeek,
      startTime: startTime,
      endTime: endTime,
      city: city,
      service: service,
      datetime: datetime,
    );
  }
}

extension OnListCheckAvailability on List<CheckAvailability> {
  List<CheckAvailabilityDto> get toDto {
    List<CheckAvailabilityDto> list = [];
    forEach((entity) => list.add(entity.toDto));
    return list;
  }
}

extension OnListCheckAvailabilityDto on List<CheckAvailabilityDto> {
  List<CheckAvailability> get toEntity {
    List<CheckAvailability> list = [];
    forEach((dto) => list.add(dto.toEntity));
    return list;
  }
}

extension OnCheckAvailabilityDto on CheckAvailabilityDto {
  CheckAvailability get toEntity {
    return CheckAvailability(
      dayOfWeek: dayOfWeek,
      startTime: startTime,
      endTime: endTime,
      city: city,
      service: service,
      datetime: datetime,
    );
  }
}
