// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_dto.freezed.dart';
part 'service_dto.g.dart';

@freezed
abstract class ServiceDto with _$ServiceDto {
  const factory ServiceDto({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'service_name') String? serviceName,
    @JsonKey(name: 'price') double? price,
  }) = _ServiceDto;

  factory ServiceDto.fromJson(Map<String, dynamic> json) =>
      _$ServiceDtoFromJson(json);
}

extension OnServiceDtoJson on Map<String, dynamic> {
  ServiceDto get toServiceDto => ServiceDto.fromJson(this);
}

extension OnListServiceDtoJson on List<Map<String, dynamic>> {
  List<ServiceDto> get toServiceDtos =>
      map<ServiceDto>((e) => e.toServiceDto).toList();
}
