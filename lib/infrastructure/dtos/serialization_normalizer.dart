import 'package:flutter/material.dart';

bool boolNormalizer(dynamic value) {
  if (value == null) return false;

  if (value.toString() == '0' || value == false) {
    return false;
  } else {
    return true;
  }
}

// String -> TimeOfDay
TimeOfDay timeOfDayFromJson(String? value) {
  if (value == null) return TimeOfDay(hour: 0, minute: 0);
  final parts = value.split(':');
  return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
}

// TimeOfDay -> String
String? timeOfDayToJson(TimeOfDay? time) {
  if (time == null) return null;
  final hour = time.hour.toString().padLeft(2, '0');
  final minute = time.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

int? toJsonBoolNormalizer(bool? value) {
  if (value == true) {
    return 1;
  } else {
    return 0;
  }
}

double stringToDoubleNormalizer(dynamic value) {
  if (value == null) {
    return 0;
  }

  return double.tryParse(value.toString()) ?? 0;
}

String dateTimeToDateAsString(dynamic value) {
  if (value == null) return "";

  return '${value.year}-${value.month.toString().padLeft(2, '0')}-${value.day.toString().padLeft(2, '0')}';
}

String dateTimeToDateWithHoursAsString(dynamic value) {
  if (value == null) return "";

  return '${value.year}-${value.month.toString().padLeft(2, '0')}-${value.day.toString().padLeft(2, '0')} ${value.hour.toString().padLeft(2, '0')}:${value.minute.toString().padLeft(2, '0')}:${value.second.toString().padLeft(2, '0')}';
}

DateTime? dateFromJson(String? value) {
  return value != null ? DateTime.parse(value) : null;
}

String? dateToJson(DateTime? date) {
  if (date == null) return null;

  return "${date.year.toString().padLeft(4, '0')}-"
      "${date.month.toString().padLeft(2, '0')}-"
      "${date.day.toString().padLeft(2, '0')} "
      "${date.hour.toString().padLeft(2, '0')}:"
      "${date.minute.toString().padLeft(2, '0')}:"
      "${date.second.toString().padLeft(2, '0')}";
}
