// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServiceDto _$ServiceDtoFromJson(Map<String, dynamic> json) => _ServiceDto(
      id: (json['id'] as num?)?.toInt(),
      serviceName: json['service_name'] as String?,
      price: (json['price'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$ServiceDtoToJson(_ServiceDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'service_name': instance.serviceName,
      'price': instance.price,
    };
