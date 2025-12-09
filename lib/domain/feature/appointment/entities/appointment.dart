import 'package:yove/domain/feature/service/entities/service.dart';
import 'package:yove/domain/feature/user/entities/user.dart';

import '../../../../infrastructure/dtos/appointment_dto.dart';

class Appointment {
  double? overallPrice;
  double? artistCommission;
  double? internalCommission;
  int? estimatedDuration;
  DateTime? expiresAt;
  int? artistId;
  int? clientId;
  int? serviceId;
  int? chatId;
  User? artist;
  User? client;
  Service? service;
  DateTime? date;

  Appointment({
    this.overallPrice,
    this.artistCommission,
    this.internalCommission,
    this.estimatedDuration,
    this.expiresAt,
    this.artistId,
    this.clientId,
    this.chatId,
    this.serviceId,
    this.artist,
    this.client,
    this.service,
    this.date,
  });
}

extension OnAppointment on Appointment {
  Appointment copyWith({
    double? overallPrice,
    double? artistCommission,
    double? internalCommission,
    int? estimatedDuration,
    DateTime? expiresAt,
    int? artistId,
    int? clientId,
    int? serviceId,
    int? chatID,
    User? artist,
    User? client,
    Service? service,
    DateTime? date,
  }) {
    return Appointment(
      overallPrice: overallPrice ?? this.overallPrice,
      artistCommission: artistCommission ?? this.artistCommission,
      internalCommission: internalCommission ?? this.internalCommission,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      expiresAt: expiresAt ?? this.expiresAt,
      artistId: artistId ?? this.artistId,
      clientId: clientId ?? this.clientId,
      serviceId: serviceId ?? this.serviceId,
      artist: artist ?? this.artist,
      client: client ?? this.client,
      service: service ?? this.service,
      date: date ?? this.date,
      chatId: chatID ?? this.chatId,
    );
  }

  AppointmentDto get toDto {
    return AppointmentDto(
      overallPrice: overallPrice,
      artistCommission: artistCommission,
      internalCommission: internalCommission,
      estimatedDuration: estimatedDuration,
      expiresAt: expiresAt,
      artistId: artistId,
      clientId: clientId,
      serviceId: serviceId,
      artist: artist?.toDto,
      client: client?.toDto,
      service: service?.toDto,
      date: date,
      chatID: chatId,
    );
  }
}

extension OnListAppointment on List<Appointment> {
  List<AppointmentDto> get toDto {
    List<AppointmentDto> list = [];
    forEach((entity) => list.add(entity.toDto));
    return list;
  }
}

extension OnListAppointmentDto on List<AppointmentDto> {
  List<Appointment> get toEntity {
    List<Appointment> list = [];
    forEach((dto) => list.add(dto.toEntity));
    return list;
  }
}

extension OnAppointmentDto on AppointmentDto {
  Appointment get toEntity {
    return Appointment(
      overallPrice: overallPrice,
      artistCommission: artistCommission,
      internalCommission: internalCommission,
      estimatedDuration: estimatedDuration,
      expiresAt: expiresAt,
      artistId: artistId,
      clientId: clientId,
      serviceId: serviceId,
      artist: artist?.toEntity,
      client: client?.toEntity,
      service: service?.toEntity,
      date: date,
      chatId: chatID,
    );
  }
}
