// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yove/domain/feature/appointment_feedback/entities/appointment_feedback.dart';
import 'package:yove/infrastructure/dtos/appointment_feedback_dto.dart';
import 'package:yove/infrastructure/dtos/availability_dto.dart';
import 'package:yove/infrastructure/dtos/serialization_normalizer.dart';
import 'package:yove/infrastructure/dtos/service_dto.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

@freezed
abstract class UserDto with _$UserDto {
  const factory UserDto({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'first_name') String? firstName,
    @JsonKey(name: 'last_name') String? lastName,
    @JsonKey(name: 'password') String? password,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'profile_picture') String? profilePicture,
    @JsonKey(name: 'gender') String? gender,
    @JsonKey(name: 'phone_number') String? phoneNumber,
    @JsonKey(name: 'country') String? country,
    @JsonKey(name: 'notation') double? notation,
    @JsonKey(name: 'jwt') String? jwt,
    @JsonKey(name: 'services') List<ServiceDto>? services,
    @JsonKey(name: 'availabilities') List<AvailabilityDto>? availabilities,
    @JsonKey(name: 'feedback') List<AppointmentFeedbackDto>? feedback,
    @JsonKey(name: 'is_artist', fromJson: boolNormalizer) bool? isArtist,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}

extension OnUserDtoJson on Map<String, dynamic> {
  UserDto get toUserDto => UserDto.fromJson(this);
}

extension OnListUserDtoJson on List<Map<String, dynamic>> {
  List<UserDto> get toUserDtos => map<UserDto>((e) => e.toUserDto).toList();
}
