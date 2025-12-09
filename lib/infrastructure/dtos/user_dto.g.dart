// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserDto _$UserDtoFromJson(Map<String, dynamic> json) => _UserDto(
      id: (json['id'] as num?)?.toInt(),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      password: json['password'] as String?,
      address: json['address'] as String?,
      email: json['email'] as String?,
      profilePicture: json['profile_picture'] as String?,
      gender: json['gender'] as String?,
      phoneNumber: json['phone_number'] as String?,
      country: json['country'] as String?,
      notation: (json['notation'] as num?)?.toDouble(),
      jwt: json['jwt'] as String?,
      services: (json['services'] as List<dynamic>?)
          ?.map((e) => ServiceDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      availabilities: (json['availabilities'] as List<dynamic>?)
          ?.map((e) => AvailabilityDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      feedback: (json['feedback'] as List<dynamic>?)
          ?.map(
              (e) => AppointmentFeedbackDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      isArtist: boolNormalizer(json['is_artist']),
    );

Map<String, dynamic> _$UserDtoToJson(_UserDto instance) => <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'password': instance.password,
      'address': instance.address,
      'email': instance.email,
      'profile_picture': instance.profilePicture,
      'gender': instance.gender,
      'phone_number': instance.phoneNumber,
      'country': instance.country,
      'notation': instance.notation,
      'jwt': instance.jwt,
      'services': instance.services,
      'availabilities': instance.availabilities,
      'feedback': instance.feedback,
      'is_artist': instance.isArtist,
    };
