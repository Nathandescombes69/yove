// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointment_feedback_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppointmentFeedbackDto {
  @JsonKey(name: 'id')
  int? get id;
  @JsonKey(name: 'written_feedback')
  String? get writtenFeedback;
  @JsonKey(name: 'artist_work_rate')
  double? get artistWorkRate;
  @JsonKey(
      name: 'is_appointment_done',
      fromJson: boolNormalizer,
      toJson: toJsonBoolNormalizer)
  bool? get isAppointmentDone;
  @JsonKey(name: 'appointment_id')
  int? get appointmentID;
  @JsonKey(name: 'artist_id')
  int? get artistID;
  @JsonKey(name: 'client_id')
  int? get clientID;
  @JsonKey(name: 'client')
  UserDto? get client;

  /// Create a copy of AppointmentFeedbackDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AppointmentFeedbackDtoCopyWith<AppointmentFeedbackDto> get copyWith =>
      _$AppointmentFeedbackDtoCopyWithImpl<AppointmentFeedbackDto>(
          this as AppointmentFeedbackDto, _$identity);

  /// Serializes this AppointmentFeedbackDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppointmentFeedbackDto &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.writtenFeedback, writtenFeedback) ||
                other.writtenFeedback == writtenFeedback) &&
            (identical(other.artistWorkRate, artistWorkRate) ||
                other.artistWorkRate == artistWorkRate) &&
            (identical(other.isAppointmentDone, isAppointmentDone) ||
                other.isAppointmentDone == isAppointmentDone) &&
            (identical(other.appointmentID, appointmentID) ||
                other.appointmentID == appointmentID) &&
            (identical(other.artistID, artistID) ||
                other.artistID == artistID) &&
            (identical(other.clientID, clientID) ||
                other.clientID == clientID) &&
            (identical(other.client, client) || other.client == client));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      writtenFeedback,
      artistWorkRate,
      isAppointmentDone,
      appointmentID,
      artistID,
      clientID,
      client);

  @override
  String toString() {
    return 'AppointmentFeedbackDto(id: $id, writtenFeedback: $writtenFeedback, artistWorkRate: $artistWorkRate, isAppointmentDone: $isAppointmentDone, appointmentID: $appointmentID, artistID: $artistID, clientID: $clientID, client: $client)';
  }
}

/// @nodoc
abstract mixin class $AppointmentFeedbackDtoCopyWith<$Res> {
  factory $AppointmentFeedbackDtoCopyWith(AppointmentFeedbackDto value,
          $Res Function(AppointmentFeedbackDto) _then) =
      _$AppointmentFeedbackDtoCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'written_feedback') String? writtenFeedback,
      @JsonKey(name: 'artist_work_rate') double? artistWorkRate,
      @JsonKey(
          name: 'is_appointment_done',
          fromJson: boolNormalizer,
          toJson: toJsonBoolNormalizer)
      bool? isAppointmentDone,
      @JsonKey(name: 'appointment_id') int? appointmentID,
      @JsonKey(name: 'artist_id') int? artistID,
      @JsonKey(name: 'client_id') int? clientID,
      @JsonKey(name: 'client') UserDto? client});

  $UserDtoCopyWith<$Res>? get client;
}

/// @nodoc
class _$AppointmentFeedbackDtoCopyWithImpl<$Res>
    implements $AppointmentFeedbackDtoCopyWith<$Res> {
  _$AppointmentFeedbackDtoCopyWithImpl(this._self, this._then);

  final AppointmentFeedbackDto _self;
  final $Res Function(AppointmentFeedbackDto) _then;

  /// Create a copy of AppointmentFeedbackDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? writtenFeedback = freezed,
    Object? artistWorkRate = freezed,
    Object? isAppointmentDone = freezed,
    Object? appointmentID = freezed,
    Object? artistID = freezed,
    Object? clientID = freezed,
    Object? client = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      writtenFeedback: freezed == writtenFeedback
          ? _self.writtenFeedback
          : writtenFeedback // ignore: cast_nullable_to_non_nullable
              as String?,
      artistWorkRate: freezed == artistWorkRate
          ? _self.artistWorkRate
          : artistWorkRate // ignore: cast_nullable_to_non_nullable
              as double?,
      isAppointmentDone: freezed == isAppointmentDone
          ? _self.isAppointmentDone
          : isAppointmentDone // ignore: cast_nullable_to_non_nullable
              as bool?,
      appointmentID: freezed == appointmentID
          ? _self.appointmentID
          : appointmentID // ignore: cast_nullable_to_non_nullable
              as int?,
      artistID: freezed == artistID
          ? _self.artistID
          : artistID // ignore: cast_nullable_to_non_nullable
              as int?,
      clientID: freezed == clientID
          ? _self.clientID
          : clientID // ignore: cast_nullable_to_non_nullable
              as int?,
      client: freezed == client
          ? _self.client
          : client // ignore: cast_nullable_to_non_nullable
              as UserDto?,
    ));
  }

  /// Create a copy of AppointmentFeedbackDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserDtoCopyWith<$Res>? get client {
    if (_self.client == null) {
      return null;
    }

    return $UserDtoCopyWith<$Res>(_self.client!, (value) {
      return _then(_self.copyWith(client: value));
    });
  }
}

/// Adds pattern-matching-related methods to [AppointmentFeedbackDto].
extension AppointmentFeedbackDtoPatterns on AppointmentFeedbackDto {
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
    TResult Function(_AppointmentFeedbackDto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AppointmentFeedbackDto() when $default != null:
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
    TResult Function(_AppointmentFeedbackDto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AppointmentFeedbackDto():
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
    TResult? Function(_AppointmentFeedbackDto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AppointmentFeedbackDto() when $default != null:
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
            @JsonKey(name: 'written_feedback') String? writtenFeedback,
            @JsonKey(name: 'artist_work_rate') double? artistWorkRate,
            @JsonKey(
                name: 'is_appointment_done',
                fromJson: boolNormalizer,
                toJson: toJsonBoolNormalizer)
            bool? isAppointmentDone,
            @JsonKey(name: 'appointment_id') int? appointmentID,
            @JsonKey(name: 'artist_id') int? artistID,
            @JsonKey(name: 'client_id') int? clientID,
            @JsonKey(name: 'client') UserDto? client)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AppointmentFeedbackDto() when $default != null:
        return $default(
            _that.id,
            _that.writtenFeedback,
            _that.artistWorkRate,
            _that.isAppointmentDone,
            _that.appointmentID,
            _that.artistID,
            _that.clientID,
            _that.client);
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
            @JsonKey(name: 'written_feedback') String? writtenFeedback,
            @JsonKey(name: 'artist_work_rate') double? artistWorkRate,
            @JsonKey(
                name: 'is_appointment_done',
                fromJson: boolNormalizer,
                toJson: toJsonBoolNormalizer)
            bool? isAppointmentDone,
            @JsonKey(name: 'appointment_id') int? appointmentID,
            @JsonKey(name: 'artist_id') int? artistID,
            @JsonKey(name: 'client_id') int? clientID,
            @JsonKey(name: 'client') UserDto? client)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AppointmentFeedbackDto():
        return $default(
            _that.id,
            _that.writtenFeedback,
            _that.artistWorkRate,
            _that.isAppointmentDone,
            _that.appointmentID,
            _that.artistID,
            _that.clientID,
            _that.client);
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
            @JsonKey(name: 'written_feedback') String? writtenFeedback,
            @JsonKey(name: 'artist_work_rate') double? artistWorkRate,
            @JsonKey(
                name: 'is_appointment_done',
                fromJson: boolNormalizer,
                toJson: toJsonBoolNormalizer)
            bool? isAppointmentDone,
            @JsonKey(name: 'appointment_id') int? appointmentID,
            @JsonKey(name: 'artist_id') int? artistID,
            @JsonKey(name: 'client_id') int? clientID,
            @JsonKey(name: 'client') UserDto? client)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AppointmentFeedbackDto() when $default != null:
        return $default(
            _that.id,
            _that.writtenFeedback,
            _that.artistWorkRate,
            _that.isAppointmentDone,
            _that.appointmentID,
            _that.artistID,
            _that.clientID,
            _that.client);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AppointmentFeedbackDto implements AppointmentFeedbackDto {
  const _AppointmentFeedbackDto(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'written_feedback') this.writtenFeedback,
      @JsonKey(name: 'artist_work_rate') this.artistWorkRate,
      @JsonKey(
          name: 'is_appointment_done',
          fromJson: boolNormalizer,
          toJson: toJsonBoolNormalizer)
      this.isAppointmentDone,
      @JsonKey(name: 'appointment_id') this.appointmentID,
      @JsonKey(name: 'artist_id') this.artistID,
      @JsonKey(name: 'client_id') this.clientID,
      @JsonKey(name: 'client') this.client});
  factory _AppointmentFeedbackDto.fromJson(Map<String, dynamic> json) =>
      _$AppointmentFeedbackDtoFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int? id;
  @override
  @JsonKey(name: 'written_feedback')
  final String? writtenFeedback;
  @override
  @JsonKey(name: 'artist_work_rate')
  final double? artistWorkRate;
  @override
  @JsonKey(
      name: 'is_appointment_done',
      fromJson: boolNormalizer,
      toJson: toJsonBoolNormalizer)
  final bool? isAppointmentDone;
  @override
  @JsonKey(name: 'appointment_id')
  final int? appointmentID;
  @override
  @JsonKey(name: 'artist_id')
  final int? artistID;
  @override
  @JsonKey(name: 'client_id')
  final int? clientID;
  @override
  @JsonKey(name: 'client')
  final UserDto? client;

  /// Create a copy of AppointmentFeedbackDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AppointmentFeedbackDtoCopyWith<_AppointmentFeedbackDto> get copyWith =>
      __$AppointmentFeedbackDtoCopyWithImpl<_AppointmentFeedbackDto>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AppointmentFeedbackDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AppointmentFeedbackDto &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.writtenFeedback, writtenFeedback) ||
                other.writtenFeedback == writtenFeedback) &&
            (identical(other.artistWorkRate, artistWorkRate) ||
                other.artistWorkRate == artistWorkRate) &&
            (identical(other.isAppointmentDone, isAppointmentDone) ||
                other.isAppointmentDone == isAppointmentDone) &&
            (identical(other.appointmentID, appointmentID) ||
                other.appointmentID == appointmentID) &&
            (identical(other.artistID, artistID) ||
                other.artistID == artistID) &&
            (identical(other.clientID, clientID) ||
                other.clientID == clientID) &&
            (identical(other.client, client) || other.client == client));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      writtenFeedback,
      artistWorkRate,
      isAppointmentDone,
      appointmentID,
      artistID,
      clientID,
      client);

  @override
  String toString() {
    return 'AppointmentFeedbackDto(id: $id, writtenFeedback: $writtenFeedback, artistWorkRate: $artistWorkRate, isAppointmentDone: $isAppointmentDone, appointmentID: $appointmentID, artistID: $artistID, clientID: $clientID, client: $client)';
  }
}

/// @nodoc
abstract mixin class _$AppointmentFeedbackDtoCopyWith<$Res>
    implements $AppointmentFeedbackDtoCopyWith<$Res> {
  factory _$AppointmentFeedbackDtoCopyWith(_AppointmentFeedbackDto value,
          $Res Function(_AppointmentFeedbackDto) _then) =
      __$AppointmentFeedbackDtoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'written_feedback') String? writtenFeedback,
      @JsonKey(name: 'artist_work_rate') double? artistWorkRate,
      @JsonKey(
          name: 'is_appointment_done',
          fromJson: boolNormalizer,
          toJson: toJsonBoolNormalizer)
      bool? isAppointmentDone,
      @JsonKey(name: 'appointment_id') int? appointmentID,
      @JsonKey(name: 'artist_id') int? artistID,
      @JsonKey(name: 'client_id') int? clientID,
      @JsonKey(name: 'client') UserDto? client});

  @override
  $UserDtoCopyWith<$Res>? get client;
}

/// @nodoc
class __$AppointmentFeedbackDtoCopyWithImpl<$Res>
    implements _$AppointmentFeedbackDtoCopyWith<$Res> {
  __$AppointmentFeedbackDtoCopyWithImpl(this._self, this._then);

  final _AppointmentFeedbackDto _self;
  final $Res Function(_AppointmentFeedbackDto) _then;

  /// Create a copy of AppointmentFeedbackDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? writtenFeedback = freezed,
    Object? artistWorkRate = freezed,
    Object? isAppointmentDone = freezed,
    Object? appointmentID = freezed,
    Object? artistID = freezed,
    Object? clientID = freezed,
    Object? client = freezed,
  }) {
    return _then(_AppointmentFeedbackDto(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      writtenFeedback: freezed == writtenFeedback
          ? _self.writtenFeedback
          : writtenFeedback // ignore: cast_nullable_to_non_nullable
              as String?,
      artistWorkRate: freezed == artistWorkRate
          ? _self.artistWorkRate
          : artistWorkRate // ignore: cast_nullable_to_non_nullable
              as double?,
      isAppointmentDone: freezed == isAppointmentDone
          ? _self.isAppointmentDone
          : isAppointmentDone // ignore: cast_nullable_to_non_nullable
              as bool?,
      appointmentID: freezed == appointmentID
          ? _self.appointmentID
          : appointmentID // ignore: cast_nullable_to_non_nullable
              as int?,
      artistID: freezed == artistID
          ? _self.artistID
          : artistID // ignore: cast_nullable_to_non_nullable
              as int?,
      clientID: freezed == clientID
          ? _self.clientID
          : clientID // ignore: cast_nullable_to_non_nullable
              as int?,
      client: freezed == client
          ? _self.client
          : client // ignore: cast_nullable_to_non_nullable
              as UserDto?,
    ));
  }

  /// Create a copy of AppointmentFeedbackDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserDtoCopyWith<$Res>? get client {
    if (_self.client == null) {
      return null;
    }

    return $UserDtoCopyWith<$Res>(_self.client!, (value) {
      return _then(_self.copyWith(client: value));
    });
  }
}

// dart format on
