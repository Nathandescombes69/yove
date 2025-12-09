// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserDto {
  @JsonKey(name: 'id')
  int? get id;
  @JsonKey(name: 'first_name')
  String? get firstName;
  @JsonKey(name: 'last_name')
  String? get lastName;
  @JsonKey(name: 'password')
  String? get password;
  @JsonKey(name: 'address')
  String? get address;
  @JsonKey(name: 'email')
  String? get email;
  @JsonKey(name: 'profile_picture')
  String? get profilePicture;
  @JsonKey(name: 'gender')
  String? get gender;
  @JsonKey(name: 'phone_number')
  String? get phoneNumber;
  @JsonKey(name: 'country')
  String? get country;
  @JsonKey(name: 'notation')
  double? get notation;
  @JsonKey(name: 'jwt')
  String? get jwt;
  @JsonKey(name: 'services')
  List<ServiceDto>? get services;
  @JsonKey(name: 'availabilities')
  List<AvailabilityDto>? get availabilities;
  @JsonKey(name: 'feedback')
  List<AppointmentFeedbackDto>? get feedback;
  @JsonKey(name: 'is_artist', fromJson: boolNormalizer)
  bool? get isArtist;

  /// Create a copy of UserDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserDtoCopyWith<UserDto> get copyWith =>
      _$UserDtoCopyWithImpl<UserDto>(this as UserDto, _$identity);

  /// Serializes this UserDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserDto &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.profilePicture, profilePicture) ||
                other.profilePicture == profilePicture) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.notation, notation) ||
                other.notation == notation) &&
            (identical(other.jwt, jwt) || other.jwt == jwt) &&
            const DeepCollectionEquality().equals(other.services, services) &&
            const DeepCollectionEquality()
                .equals(other.availabilities, availabilities) &&
            const DeepCollectionEquality().equals(other.feedback, feedback) &&
            (identical(other.isArtist, isArtist) ||
                other.isArtist == isArtist));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      firstName,
      lastName,
      password,
      address,
      email,
      profilePicture,
      gender,
      phoneNumber,
      country,
      notation,
      jwt,
      const DeepCollectionEquality().hash(services),
      const DeepCollectionEquality().hash(availabilities),
      const DeepCollectionEquality().hash(feedback),
      isArtist);

  @override
  String toString() {
    return 'UserDto(id: $id, firstName: $firstName, lastName: $lastName, password: $password, address: $address, email: $email, profilePicture: $profilePicture, gender: $gender, phoneNumber: $phoneNumber, country: $country, notation: $notation, jwt: $jwt, services: $services, availabilities: $availabilities, feedback: $feedback, isArtist: $isArtist)';
  }
}

/// @nodoc
abstract mixin class $UserDtoCopyWith<$Res> {
  factory $UserDtoCopyWith(UserDto value, $Res Function(UserDto) _then) =
      _$UserDtoCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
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
      @JsonKey(name: 'is_artist', fromJson: boolNormalizer) bool? isArtist});
}

/// @nodoc
class _$UserDtoCopyWithImpl<$Res> implements $UserDtoCopyWith<$Res> {
  _$UserDtoCopyWithImpl(this._self, this._then);

  final UserDto _self;
  final $Res Function(UserDto) _then;

  /// Create a copy of UserDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? password = freezed,
    Object? address = freezed,
    Object? email = freezed,
    Object? profilePicture = freezed,
    Object? gender = freezed,
    Object? phoneNumber = freezed,
    Object? country = freezed,
    Object? notation = freezed,
    Object? jwt = freezed,
    Object? services = freezed,
    Object? availabilities = freezed,
    Object? feedback = freezed,
    Object? isArtist = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      firstName: freezed == firstName
          ? _self.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _self.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      password: freezed == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      profilePicture: freezed == profilePicture
          ? _self.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _self.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      country: freezed == country
          ? _self.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      notation: freezed == notation
          ? _self.notation
          : notation // ignore: cast_nullable_to_non_nullable
              as double?,
      jwt: freezed == jwt
          ? _self.jwt
          : jwt // ignore: cast_nullable_to_non_nullable
              as String?,
      services: freezed == services
          ? _self.services
          : services // ignore: cast_nullable_to_non_nullable
              as List<ServiceDto>?,
      availabilities: freezed == availabilities
          ? _self.availabilities
          : availabilities // ignore: cast_nullable_to_non_nullable
              as List<AvailabilityDto>?,
      feedback: freezed == feedback
          ? _self.feedback
          : feedback // ignore: cast_nullable_to_non_nullable
              as List<AppointmentFeedbackDto>?,
      isArtist: freezed == isArtist
          ? _self.isArtist
          : isArtist // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// Adds pattern-matching-related methods to [UserDto].
extension UserDtoPatterns on UserDto {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_UserDto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserDto() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_UserDto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserDto():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_UserDto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserDto() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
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
            @JsonKey(name: 'availabilities')
            List<AvailabilityDto>? availabilities,
            @JsonKey(name: 'feedback') List<AppointmentFeedbackDto>? feedback,
            @JsonKey(name: 'is_artist', fromJson: boolNormalizer)
            bool? isArtist)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserDto() when $default != null:
        return $default(
            _that.id,
            _that.firstName,
            _that.lastName,
            _that.password,
            _that.address,
            _that.email,
            _that.profilePicture,
            _that.gender,
            _that.phoneNumber,
            _that.country,
            _that.notation,
            _that.jwt,
            _that.services,
            _that.availabilities,
            _that.feedback,
            _that.isArtist);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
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
            @JsonKey(name: 'availabilities')
            List<AvailabilityDto>? availabilities,
            @JsonKey(name: 'feedback') List<AppointmentFeedbackDto>? feedback,
            @JsonKey(name: 'is_artist', fromJson: boolNormalizer)
            bool? isArtist)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserDto():
        return $default(
            _that.id,
            _that.firstName,
            _that.lastName,
            _that.password,
            _that.address,
            _that.email,
            _that.profilePicture,
            _that.gender,
            _that.phoneNumber,
            _that.country,
            _that.notation,
            _that.jwt,
            _that.services,
            _that.availabilities,
            _that.feedback,
            _that.isArtist);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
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
            @JsonKey(name: 'availabilities')
            List<AvailabilityDto>? availabilities,
            @JsonKey(name: 'feedback') List<AppointmentFeedbackDto>? feedback,
            @JsonKey(name: 'is_artist', fromJson: boolNormalizer)
            bool? isArtist)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserDto() when $default != null:
        return $default(
            _that.id,
            _that.firstName,
            _that.lastName,
            _that.password,
            _that.address,
            _that.email,
            _that.profilePicture,
            _that.gender,
            _that.phoneNumber,
            _that.country,
            _that.notation,
            _that.jwt,
            _that.services,
            _that.availabilities,
            _that.feedback,
            _that.isArtist);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UserDto implements UserDto {
  const _UserDto(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'first_name') this.firstName,
      @JsonKey(name: 'last_name') this.lastName,
      @JsonKey(name: 'password') this.password,
      @JsonKey(name: 'address') this.address,
      @JsonKey(name: 'email') this.email,
      @JsonKey(name: 'profile_picture') this.profilePicture,
      @JsonKey(name: 'gender') this.gender,
      @JsonKey(name: 'phone_number') this.phoneNumber,
      @JsonKey(name: 'country') this.country,
      @JsonKey(name: 'notation') this.notation,
      @JsonKey(name: 'jwt') this.jwt,
      @JsonKey(name: 'services') final List<ServiceDto>? services,
      @JsonKey(name: 'availabilities')
      final List<AvailabilityDto>? availabilities,
      @JsonKey(name: 'feedback') final List<AppointmentFeedbackDto>? feedback,
      @JsonKey(name: 'is_artist', fromJson: boolNormalizer) this.isArtist})
      : _services = services,
        _availabilities = availabilities,
        _feedback = feedback;
  factory _UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int? id;
  @override
  @JsonKey(name: 'first_name')
  final String? firstName;
  @override
  @JsonKey(name: 'last_name')
  final String? lastName;
  @override
  @JsonKey(name: 'password')
  final String? password;
  @override
  @JsonKey(name: 'address')
  final String? address;
  @override
  @JsonKey(name: 'email')
  final String? email;
  @override
  @JsonKey(name: 'profile_picture')
  final String? profilePicture;
  @override
  @JsonKey(name: 'gender')
  final String? gender;
  @override
  @JsonKey(name: 'phone_number')
  final String? phoneNumber;
  @override
  @JsonKey(name: 'country')
  final String? country;
  @override
  @JsonKey(name: 'notation')
  final double? notation;
  @override
  @JsonKey(name: 'jwt')
  final String? jwt;
  final List<ServiceDto>? _services;
  @override
  @JsonKey(name: 'services')
  List<ServiceDto>? get services {
    final value = _services;
    if (value == null) return null;
    if (_services is EqualUnmodifiableListView) return _services;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<AvailabilityDto>? _availabilities;
  @override
  @JsonKey(name: 'availabilities')
  List<AvailabilityDto>? get availabilities {
    final value = _availabilities;
    if (value == null) return null;
    if (_availabilities is EqualUnmodifiableListView) return _availabilities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<AppointmentFeedbackDto>? _feedback;
  @override
  @JsonKey(name: 'feedback')
  List<AppointmentFeedbackDto>? get feedback {
    final value = _feedback;
    if (value == null) return null;
    if (_feedback is EqualUnmodifiableListView) return _feedback;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'is_artist', fromJson: boolNormalizer)
  final bool? isArtist;

  /// Create a copy of UserDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserDtoCopyWith<_UserDto> get copyWith =>
      __$UserDtoCopyWithImpl<_UserDto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserDto &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.profilePicture, profilePicture) ||
                other.profilePicture == profilePicture) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.notation, notation) ||
                other.notation == notation) &&
            (identical(other.jwt, jwt) || other.jwt == jwt) &&
            const DeepCollectionEquality().equals(other._services, _services) &&
            const DeepCollectionEquality()
                .equals(other._availabilities, _availabilities) &&
            const DeepCollectionEquality().equals(other._feedback, _feedback) &&
            (identical(other.isArtist, isArtist) ||
                other.isArtist == isArtist));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      firstName,
      lastName,
      password,
      address,
      email,
      profilePicture,
      gender,
      phoneNumber,
      country,
      notation,
      jwt,
      const DeepCollectionEquality().hash(_services),
      const DeepCollectionEquality().hash(_availabilities),
      const DeepCollectionEquality().hash(_feedback),
      isArtist);

  @override
  String toString() {
    return 'UserDto(id: $id, firstName: $firstName, lastName: $lastName, password: $password, address: $address, email: $email, profilePicture: $profilePicture, gender: $gender, phoneNumber: $phoneNumber, country: $country, notation: $notation, jwt: $jwt, services: $services, availabilities: $availabilities, feedback: $feedback, isArtist: $isArtist)';
  }
}

/// @nodoc
abstract mixin class _$UserDtoCopyWith<$Res> implements $UserDtoCopyWith<$Res> {
  factory _$UserDtoCopyWith(_UserDto value, $Res Function(_UserDto) _then) =
      __$UserDtoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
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
      @JsonKey(name: 'is_artist', fromJson: boolNormalizer) bool? isArtist});
}

/// @nodoc
class __$UserDtoCopyWithImpl<$Res> implements _$UserDtoCopyWith<$Res> {
  __$UserDtoCopyWithImpl(this._self, this._then);

  final _UserDto _self;
  final $Res Function(_UserDto) _then;

  /// Create a copy of UserDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? password = freezed,
    Object? address = freezed,
    Object? email = freezed,
    Object? profilePicture = freezed,
    Object? gender = freezed,
    Object? phoneNumber = freezed,
    Object? country = freezed,
    Object? notation = freezed,
    Object? jwt = freezed,
    Object? services = freezed,
    Object? availabilities = freezed,
    Object? feedback = freezed,
    Object? isArtist = freezed,
  }) {
    return _then(_UserDto(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      firstName: freezed == firstName
          ? _self.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _self.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      password: freezed == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _self.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      profilePicture: freezed == profilePicture
          ? _self.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _self.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      country: freezed == country
          ? _self.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      notation: freezed == notation
          ? _self.notation
          : notation // ignore: cast_nullable_to_non_nullable
              as double?,
      jwt: freezed == jwt
          ? _self.jwt
          : jwt // ignore: cast_nullable_to_non_nullable
              as String?,
      services: freezed == services
          ? _self._services
          : services // ignore: cast_nullable_to_non_nullable
              as List<ServiceDto>?,
      availabilities: freezed == availabilities
          ? _self._availabilities
          : availabilities // ignore: cast_nullable_to_non_nullable
              as List<AvailabilityDto>?,
      feedback: freezed == feedback
          ? _self._feedback
          : feedback // ignore: cast_nullable_to_non_nullable
              as List<AppointmentFeedbackDto>?,
      isArtist: freezed == isArtist
          ? _self.isArtist
          : isArtist // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

// dart format on
