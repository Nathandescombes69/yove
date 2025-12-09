// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppointmentDto _$AppointmentDtoFromJson(Map<String, dynamic> json) =>
    _AppointmentDto(
      overallPrice: (json['overall_price'] as num?)?.toDouble(),
      artistCommission: (json['artist_commission'] as num?)?.toDouble(),
      internalCommission: (json['internal_commission'] as num?)?.toDouble(),
      estimatedDuration: (json['estimated_duration'] as num?)?.toInt(),
      expiresAt: json['expires_at'] == null
          ? null
          : DateTime.parse(json['expires_at'] as String),
      artistId: (json['artist_id'] as num?)?.toInt(),
      clientId: (json['client_id'] as num?)?.toInt(),
      serviceId: (json['service_id'] as num?)?.toInt(),
      feedbackId: (json['feedback_id'] as num?)?.toInt(),
      chatID: (json['chat_id'] as num?)?.toInt(),
      date: dateFromJson(json['date'] as String?),
      artist: json['artist'] == null
          ? null
          : UserDto.fromJson(json['artist'] as Map<String, dynamic>),
      client: json['client'] == null
          ? null
          : UserDto.fromJson(json['client'] as Map<String, dynamic>),
      service: json['service'] == null
          ? null
          : ServiceDto.fromJson(json['service'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AppointmentDtoToJson(_AppointmentDto instance) =>
    <String, dynamic>{
      'overall_price': instance.overallPrice,
      'artist_commission': instance.artistCommission,
      'internal_commission': instance.internalCommission,
      'estimated_duration': instance.estimatedDuration,
      'expires_at': instance.expiresAt?.toIso8601String(),
      'artist_id': instance.artistId,
      'client_id': instance.clientId,
      'service_id': instance.serviceId,
      'feedback_id': instance.feedbackId,
      'chat_id': instance.chatID,
      'date': dateToJson(instance.date),
      'artist': instance.artist,
      'client': instance.client,
      'service': instance.service,
    };
