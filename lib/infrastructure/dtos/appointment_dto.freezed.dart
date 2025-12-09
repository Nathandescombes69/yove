// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointment_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppointmentDto {
  @JsonKey(name: 'overall_price')
  double? get overallPrice;
  @JsonKey(name: 'artist_commission')
  double? get artistCommission;
  @JsonKey(name: 'internal_commission')
  double? get internalCommission;
  @JsonKey(name: 'estimated_duration')
  int? get estimatedDuration;
  @JsonKey(name: 'expires_at')
  DateTime? get expiresAt;
  @JsonKey(name: 'artist_id')
  int? get artistId;
  @JsonKey(name: 'client_id')
  int? get clientId;
  @JsonKey(name: 'service_id')
  int? get serviceId;
  @JsonKey(name: 'feedback_id')
  int? get feedbackId;
  @JsonKey(name: 'chat_id')
  int? get chatID;
  @JsonKey(name: 'date', toJson: dateToJson, fromJson: dateFromJson)
  DateTime? get date;
  @JsonKey(name: 'artist')
  UserDto? get artist;
  @JsonKey(name: 'client')
  UserDto? get client;
  @JsonKey(name: 'service')
  ServiceDto? get service;

  /// Create a copy of AppointmentDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AppointmentDtoCopyWith<AppointmentDto> get copyWith =>
      _$AppointmentDtoCopyWithImpl<AppointmentDto>(
          this as AppointmentDto, _$identity);

  /// Serializes this AppointmentDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppointmentDto &&
            (identical(other.overallPrice, overallPrice) ||
                other.overallPrice == overallPrice) &&
            (identical(other.artistCommission, artistCommission) ||
                other.artistCommission == artistCommission) &&
            (identical(other.internalCommission, internalCommission) ||
                other.internalCommission == internalCommission) &&
            (identical(other.estimatedDuration, estimatedDuration) ||
                other.estimatedDuration == estimatedDuration) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.artistId, artistId) ||
                other.artistId == artistId) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId) &&
            (identical(other.feedbackId, feedbackId) ||
                other.feedbackId == feedbackId) &&
            (identical(other.chatID, chatID) || other.chatID == chatID) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.artist, artist) || other.artist == artist) &&
            (identical(other.client, client) || other.client == client) &&
            (identical(other.service, service) || other.service == service));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      overallPrice,
      artistCommission,
      internalCommission,
      estimatedDuration,
      expiresAt,
      artistId,
      clientId,
      serviceId,
      feedbackId,
      chatID,
      date,
      artist,
      client,
      service);

  @override
  String toString() {
    return 'AppointmentDto(overallPrice: $overallPrice, artistCommission: $artistCommission, internalCommission: $internalCommission, estimatedDuration: $estimatedDuration, expiresAt: $expiresAt, artistId: $artistId, clientId: $clientId, serviceId: $serviceId, feedbackId: $feedbackId, chatID: $chatID, date: $date, artist: $artist, client: $client, service: $service)';
  }
}

/// @nodoc
abstract mixin class $AppointmentDtoCopyWith<$Res> {
  factory $AppointmentDtoCopyWith(
          AppointmentDto value, $Res Function(AppointmentDto) _then) =
      _$AppointmentDtoCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'overall_price') double? overallPrice,
      @JsonKey(name: 'artist_commission') double? artistCommission,
      @JsonKey(name: 'internal_commission') double? internalCommission,
      @JsonKey(name: 'estimated_duration') int? estimatedDuration,
      @JsonKey(name: 'expires_at') DateTime? expiresAt,
      @JsonKey(name: 'artist_id') int? artistId,
      @JsonKey(name: 'client_id') int? clientId,
      @JsonKey(name: 'service_id') int? serviceId,
      @JsonKey(name: 'feedback_id') int? feedbackId,
      @JsonKey(name: 'chat_id') int? chatID,
      @JsonKey(name: 'date', toJson: dateToJson, fromJson: dateFromJson)
      DateTime? date,
      @JsonKey(name: 'artist') UserDto? artist,
      @JsonKey(name: 'client') UserDto? client,
      @JsonKey(name: 'service') ServiceDto? service});

  $UserDtoCopyWith<$Res>? get artist;
  $UserDtoCopyWith<$Res>? get client;
  $ServiceDtoCopyWith<$Res>? get service;
}

/// @nodoc
class _$AppointmentDtoCopyWithImpl<$Res>
    implements $AppointmentDtoCopyWith<$Res> {
  _$AppointmentDtoCopyWithImpl(this._self, this._then);

  final AppointmentDto _self;
  final $Res Function(AppointmentDto) _then;

  /// Create a copy of AppointmentDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overallPrice = freezed,
    Object? artistCommission = freezed,
    Object? internalCommission = freezed,
    Object? estimatedDuration = freezed,
    Object? expiresAt = freezed,
    Object? artistId = freezed,
    Object? clientId = freezed,
    Object? serviceId = freezed,
    Object? feedbackId = freezed,
    Object? chatID = freezed,
    Object? date = freezed,
    Object? artist = freezed,
    Object? client = freezed,
    Object? service = freezed,
  }) {
    return _then(_self.copyWith(
      overallPrice: freezed == overallPrice
          ? _self.overallPrice
          : overallPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      artistCommission: freezed == artistCommission
          ? _self.artistCommission
          : artistCommission // ignore: cast_nullable_to_non_nullable
              as double?,
      internalCommission: freezed == internalCommission
          ? _self.internalCommission
          : internalCommission // ignore: cast_nullable_to_non_nullable
              as double?,
      estimatedDuration: freezed == estimatedDuration
          ? _self.estimatedDuration
          : estimatedDuration // ignore: cast_nullable_to_non_nullable
              as int?,
      expiresAt: freezed == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      artistId: freezed == artistId
          ? _self.artistId
          : artistId // ignore: cast_nullable_to_non_nullable
              as int?,
      clientId: freezed == clientId
          ? _self.clientId
          : clientId // ignore: cast_nullable_to_non_nullable
              as int?,
      serviceId: freezed == serviceId
          ? _self.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as int?,
      feedbackId: freezed == feedbackId
          ? _self.feedbackId
          : feedbackId // ignore: cast_nullable_to_non_nullable
              as int?,
      chatID: freezed == chatID
          ? _self.chatID
          : chatID // ignore: cast_nullable_to_non_nullable
              as int?,
      date: freezed == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      artist: freezed == artist
          ? _self.artist
          : artist // ignore: cast_nullable_to_non_nullable
              as UserDto?,
      client: freezed == client
          ? _self.client
          : client // ignore: cast_nullable_to_non_nullable
              as UserDto?,
      service: freezed == service
          ? _self.service
          : service // ignore: cast_nullable_to_non_nullable
              as ServiceDto?,
    ));
  }

  /// Create a copy of AppointmentDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserDtoCopyWith<$Res>? get artist {
    if (_self.artist == null) {
      return null;
    }

    return $UserDtoCopyWith<$Res>(_self.artist!, (value) {
      return _then(_self.copyWith(artist: value));
    });
  }

  /// Create a copy of AppointmentDto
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

  /// Create a copy of AppointmentDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ServiceDtoCopyWith<$Res>? get service {
    if (_self.service == null) {
      return null;
    }

    return $ServiceDtoCopyWith<$Res>(_self.service!, (value) {
      return _then(_self.copyWith(service: value));
    });
  }
}

/// Adds pattern-matching-related methods to [AppointmentDto].
extension AppointmentDtoPatterns on AppointmentDto {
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
    TResult Function(_AppointmentDto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AppointmentDto() when $default != null:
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
    TResult Function(_AppointmentDto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AppointmentDto():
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
    TResult? Function(_AppointmentDto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AppointmentDto() when $default != null:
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
            @JsonKey(name: 'overall_price') double? overallPrice,
            @JsonKey(name: 'artist_commission') double? artistCommission,
            @JsonKey(name: 'internal_commission') double? internalCommission,
            @JsonKey(name: 'estimated_duration') int? estimatedDuration,
            @JsonKey(name: 'expires_at') DateTime? expiresAt,
            @JsonKey(name: 'artist_id') int? artistId,
            @JsonKey(name: 'client_id') int? clientId,
            @JsonKey(name: 'service_id') int? serviceId,
            @JsonKey(name: 'feedback_id') int? feedbackId,
            @JsonKey(name: 'chat_id') int? chatID,
            @JsonKey(name: 'date', toJson: dateToJson, fromJson: dateFromJson)
            DateTime? date,
            @JsonKey(name: 'artist') UserDto? artist,
            @JsonKey(name: 'client') UserDto? client,
            @JsonKey(name: 'service') ServiceDto? service)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AppointmentDto() when $default != null:
        return $default(
            _that.overallPrice,
            _that.artistCommission,
            _that.internalCommission,
            _that.estimatedDuration,
            _that.expiresAt,
            _that.artistId,
            _that.clientId,
            _that.serviceId,
            _that.feedbackId,
            _that.chatID,
            _that.date,
            _that.artist,
            _that.client,
            _that.service);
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
            @JsonKey(name: 'overall_price') double? overallPrice,
            @JsonKey(name: 'artist_commission') double? artistCommission,
            @JsonKey(name: 'internal_commission') double? internalCommission,
            @JsonKey(name: 'estimated_duration') int? estimatedDuration,
            @JsonKey(name: 'expires_at') DateTime? expiresAt,
            @JsonKey(name: 'artist_id') int? artistId,
            @JsonKey(name: 'client_id') int? clientId,
            @JsonKey(name: 'service_id') int? serviceId,
            @JsonKey(name: 'feedback_id') int? feedbackId,
            @JsonKey(name: 'chat_id') int? chatID,
            @JsonKey(name: 'date', toJson: dateToJson, fromJson: dateFromJson)
            DateTime? date,
            @JsonKey(name: 'artist') UserDto? artist,
            @JsonKey(name: 'client') UserDto? client,
            @JsonKey(name: 'service') ServiceDto? service)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AppointmentDto():
        return $default(
            _that.overallPrice,
            _that.artistCommission,
            _that.internalCommission,
            _that.estimatedDuration,
            _that.expiresAt,
            _that.artistId,
            _that.clientId,
            _that.serviceId,
            _that.feedbackId,
            _that.chatID,
            _that.date,
            _that.artist,
            _that.client,
            _that.service);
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
            @JsonKey(name: 'overall_price') double? overallPrice,
            @JsonKey(name: 'artist_commission') double? artistCommission,
            @JsonKey(name: 'internal_commission') double? internalCommission,
            @JsonKey(name: 'estimated_duration') int? estimatedDuration,
            @JsonKey(name: 'expires_at') DateTime? expiresAt,
            @JsonKey(name: 'artist_id') int? artistId,
            @JsonKey(name: 'client_id') int? clientId,
            @JsonKey(name: 'service_id') int? serviceId,
            @JsonKey(name: 'feedback_id') int? feedbackId,
            @JsonKey(name: 'chat_id') int? chatID,
            @JsonKey(name: 'date', toJson: dateToJson, fromJson: dateFromJson)
            DateTime? date,
            @JsonKey(name: 'artist') UserDto? artist,
            @JsonKey(name: 'client') UserDto? client,
            @JsonKey(name: 'service') ServiceDto? service)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AppointmentDto() when $default != null:
        return $default(
            _that.overallPrice,
            _that.artistCommission,
            _that.internalCommission,
            _that.estimatedDuration,
            _that.expiresAt,
            _that.artistId,
            _that.clientId,
            _that.serviceId,
            _that.feedbackId,
            _that.chatID,
            _that.date,
            _that.artist,
            _that.client,
            _that.service);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AppointmentDto implements AppointmentDto {
  const _AppointmentDto(
      {@JsonKey(name: 'overall_price') this.overallPrice,
      @JsonKey(name: 'artist_commission') this.artistCommission,
      @JsonKey(name: 'internal_commission') this.internalCommission,
      @JsonKey(name: 'estimated_duration') this.estimatedDuration,
      @JsonKey(name: 'expires_at') this.expiresAt,
      @JsonKey(name: 'artist_id') this.artistId,
      @JsonKey(name: 'client_id') this.clientId,
      @JsonKey(name: 'service_id') this.serviceId,
      @JsonKey(name: 'feedback_id') this.feedbackId,
      @JsonKey(name: 'chat_id') this.chatID,
      @JsonKey(name: 'date', toJson: dateToJson, fromJson: dateFromJson)
      this.date,
      @JsonKey(name: 'artist') this.artist,
      @JsonKey(name: 'client') this.client,
      @JsonKey(name: 'service') this.service});
  factory _AppointmentDto.fromJson(Map<String, dynamic> json) =>
      _$AppointmentDtoFromJson(json);

  @override
  @JsonKey(name: 'overall_price')
  final double? overallPrice;
  @override
  @JsonKey(name: 'artist_commission')
  final double? artistCommission;
  @override
  @JsonKey(name: 'internal_commission')
  final double? internalCommission;
  @override
  @JsonKey(name: 'estimated_duration')
  final int? estimatedDuration;
  @override
  @JsonKey(name: 'expires_at')
  final DateTime? expiresAt;
  @override
  @JsonKey(name: 'artist_id')
  final int? artistId;
  @override
  @JsonKey(name: 'client_id')
  final int? clientId;
  @override
  @JsonKey(name: 'service_id')
  final int? serviceId;
  @override
  @JsonKey(name: 'feedback_id')
  final int? feedbackId;
  @override
  @JsonKey(name: 'chat_id')
  final int? chatID;
  @override
  @JsonKey(name: 'date', toJson: dateToJson, fromJson: dateFromJson)
  final DateTime? date;
  @override
  @JsonKey(name: 'artist')
  final UserDto? artist;
  @override
  @JsonKey(name: 'client')
  final UserDto? client;
  @override
  @JsonKey(name: 'service')
  final ServiceDto? service;

  /// Create a copy of AppointmentDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AppointmentDtoCopyWith<_AppointmentDto> get copyWith =>
      __$AppointmentDtoCopyWithImpl<_AppointmentDto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AppointmentDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AppointmentDto &&
            (identical(other.overallPrice, overallPrice) ||
                other.overallPrice == overallPrice) &&
            (identical(other.artistCommission, artistCommission) ||
                other.artistCommission == artistCommission) &&
            (identical(other.internalCommission, internalCommission) ||
                other.internalCommission == internalCommission) &&
            (identical(other.estimatedDuration, estimatedDuration) ||
                other.estimatedDuration == estimatedDuration) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.artistId, artistId) ||
                other.artistId == artistId) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId) &&
            (identical(other.feedbackId, feedbackId) ||
                other.feedbackId == feedbackId) &&
            (identical(other.chatID, chatID) || other.chatID == chatID) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.artist, artist) || other.artist == artist) &&
            (identical(other.client, client) || other.client == client) &&
            (identical(other.service, service) || other.service == service));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      overallPrice,
      artistCommission,
      internalCommission,
      estimatedDuration,
      expiresAt,
      artistId,
      clientId,
      serviceId,
      feedbackId,
      chatID,
      date,
      artist,
      client,
      service);

  @override
  String toString() {
    return 'AppointmentDto(overallPrice: $overallPrice, artistCommission: $artistCommission, internalCommission: $internalCommission, estimatedDuration: $estimatedDuration, expiresAt: $expiresAt, artistId: $artistId, clientId: $clientId, serviceId: $serviceId, feedbackId: $feedbackId, chatID: $chatID, date: $date, artist: $artist, client: $client, service: $service)';
  }
}

/// @nodoc
abstract mixin class _$AppointmentDtoCopyWith<$Res>
    implements $AppointmentDtoCopyWith<$Res> {
  factory _$AppointmentDtoCopyWith(
          _AppointmentDto value, $Res Function(_AppointmentDto) _then) =
      __$AppointmentDtoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'overall_price') double? overallPrice,
      @JsonKey(name: 'artist_commission') double? artistCommission,
      @JsonKey(name: 'internal_commission') double? internalCommission,
      @JsonKey(name: 'estimated_duration') int? estimatedDuration,
      @JsonKey(name: 'expires_at') DateTime? expiresAt,
      @JsonKey(name: 'artist_id') int? artistId,
      @JsonKey(name: 'client_id') int? clientId,
      @JsonKey(name: 'service_id') int? serviceId,
      @JsonKey(name: 'feedback_id') int? feedbackId,
      @JsonKey(name: 'chat_id') int? chatID,
      @JsonKey(name: 'date', toJson: dateToJson, fromJson: dateFromJson)
      DateTime? date,
      @JsonKey(name: 'artist') UserDto? artist,
      @JsonKey(name: 'client') UserDto? client,
      @JsonKey(name: 'service') ServiceDto? service});

  @override
  $UserDtoCopyWith<$Res>? get artist;
  @override
  $UserDtoCopyWith<$Res>? get client;
  @override
  $ServiceDtoCopyWith<$Res>? get service;
}

/// @nodoc
class __$AppointmentDtoCopyWithImpl<$Res>
    implements _$AppointmentDtoCopyWith<$Res> {
  __$AppointmentDtoCopyWithImpl(this._self, this._then);

  final _AppointmentDto _self;
  final $Res Function(_AppointmentDto) _then;

  /// Create a copy of AppointmentDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? overallPrice = freezed,
    Object? artistCommission = freezed,
    Object? internalCommission = freezed,
    Object? estimatedDuration = freezed,
    Object? expiresAt = freezed,
    Object? artistId = freezed,
    Object? clientId = freezed,
    Object? serviceId = freezed,
    Object? feedbackId = freezed,
    Object? chatID = freezed,
    Object? date = freezed,
    Object? artist = freezed,
    Object? client = freezed,
    Object? service = freezed,
  }) {
    return _then(_AppointmentDto(
      overallPrice: freezed == overallPrice
          ? _self.overallPrice
          : overallPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      artistCommission: freezed == artistCommission
          ? _self.artistCommission
          : artistCommission // ignore: cast_nullable_to_non_nullable
              as double?,
      internalCommission: freezed == internalCommission
          ? _self.internalCommission
          : internalCommission // ignore: cast_nullable_to_non_nullable
              as double?,
      estimatedDuration: freezed == estimatedDuration
          ? _self.estimatedDuration
          : estimatedDuration // ignore: cast_nullable_to_non_nullable
              as int?,
      expiresAt: freezed == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      artistId: freezed == artistId
          ? _self.artistId
          : artistId // ignore: cast_nullable_to_non_nullable
              as int?,
      clientId: freezed == clientId
          ? _self.clientId
          : clientId // ignore: cast_nullable_to_non_nullable
              as int?,
      serviceId: freezed == serviceId
          ? _self.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as int?,
      feedbackId: freezed == feedbackId
          ? _self.feedbackId
          : feedbackId // ignore: cast_nullable_to_non_nullable
              as int?,
      chatID: freezed == chatID
          ? _self.chatID
          : chatID // ignore: cast_nullable_to_non_nullable
              as int?,
      date: freezed == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      artist: freezed == artist
          ? _self.artist
          : artist // ignore: cast_nullable_to_non_nullable
              as UserDto?,
      client: freezed == client
          ? _self.client
          : client // ignore: cast_nullable_to_non_nullable
              as UserDto?,
      service: freezed == service
          ? _self.service
          : service // ignore: cast_nullable_to_non_nullable
              as ServiceDto?,
    ));
  }

  /// Create a copy of AppointmentDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserDtoCopyWith<$Res>? get artist {
    if (_self.artist == null) {
      return null;
    }

    return $UserDtoCopyWith<$Res>(_self.artist!, (value) {
      return _then(_self.copyWith(artist: value));
    });
  }

  /// Create a copy of AppointmentDto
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

  /// Create a copy of AppointmentDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ServiceDtoCopyWith<$Res>? get service {
    if (_self.service == null) {
      return null;
    }

    return $ServiceDtoCopyWith<$Res>(_self.service!, (value) {
      return _then(_self.copyWith(service: value));
    });
  }
}

// dart format on
