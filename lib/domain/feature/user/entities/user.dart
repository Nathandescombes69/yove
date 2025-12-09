import 'package:yove/domain/feature/appointment_feedback/entities/appointment_feedback.dart';
import 'package:yove/domain/feature/availability/entities/availability.dart';
import 'package:yove/domain/feature/service/entities/service.dart';

import '../../../../infrastructure/dtos/user_dto.dart';

class User {
  int? id;
  String? firstName;
  String? lastName;
  String? password;
  String? address;
  String? email;
  String? gender;
  String? phoneNumber;
  String? country;
  double? notation;
  String? jwt;
  bool? isArtist;
  String? profilePicture;
  List<Service>? services;
  List<Availability>? availabilities;
  List<AppointmentFeedback>? feedback;
  User({
    this.id,
    this.firstName,
    this.lastName,
    this.password,
    this.address,
    this.email,
    this.gender,
    this.phoneNumber,
    this.country,
    this.notation,
    this.jwt,
    this.isArtist,
    this.profilePicture,
    this.services,
    this.availabilities,
    this.feedback,
  });

  @override
  String toString() {
    return """
    id => $id
    firstName => $firstName
    lastName => $lastName
    feedback => $feedback
    """;
  }
}

extension OnUser on User {
  User copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? password,
    String? address,
    String? email,
    String? gender,
    String? phoneNumber,
    String? country,
    double? notation,
    String? jwt,
    bool? isArtist,
    String? profilePicture,
    List<Service>? services,
    List<Availability>? availabilities,
    List<AppointmentFeedback>? feedback,
  }) {
    return User(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      password: password ?? this.password,
      address: address ?? this.address,
      email: email ?? this.email,
      gender: gender ?? this.gender,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      country: country ?? this.country,
      notation: notation ?? this.notation,
      jwt: jwt ?? this.jwt,
      isArtist: isArtist ?? this.isArtist,
      profilePicture: profilePicture ?? this.profilePicture,
      services: services ?? this.services,
      availabilities: availabilities ?? this.availabilities,
      feedback: feedback ?? this.feedback,
    );
  }

  UserDto get toDto {
    return UserDto(
      id: id,
      firstName: firstName,
      lastName: lastName,
      password: password,
      address: address,
      email: email,
      gender: gender,
      phoneNumber: phoneNumber,
      country: country,
      notation: notation,
      jwt: jwt,
      isArtist: isArtist,
      profilePicture: profilePicture,
      services: services?.toDto,
      availabilities: availabilities?.toDto,
      feedback: feedback?.toDto,
    );
  }
}

extension OnListUser on List<User> {
  List<UserDto> get toDto {
    List<UserDto> list = [];
    forEach((entity) => list.add(entity.toDto));
    return list;
  }
}

extension OnListUserDto on List<UserDto> {
  List<User> get toEntity {
    List<User> list = [];
    forEach((dto) => list.add(dto.toEntity));
    return list;
  }
}

extension OnUserDto on UserDto {
  User get toEntity {
    return User(
      id: id,
      firstName: firstName,
      lastName: lastName,
      password: password,
      address: address,
      email: email,
      gender: gender,
      phoneNumber: phoneNumber,
      country: country,
      notation: notation,
      jwt: jwt,
      isArtist: isArtist,
      profilePicture: profilePicture,
      services: services?.toEntity,
      availabilities: availabilities?.toEntity,
      feedback: feedback?.toEntity,
    );
  }
}
