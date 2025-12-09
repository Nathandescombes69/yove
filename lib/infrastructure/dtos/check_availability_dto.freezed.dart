// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'check_availability_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CheckAvailabilityDto {
  @JsonKey(name: 'day_of_week')
  int? get dayOfWeek;
  @JsonKey(
      name: 'start_time', fromJson: timeOfDayFromJson, toJson: timeOfDayToJson)
  TimeOfDay? get startTime;
  @JsonKey(
      name: 'end_time', fromJson: timeOfDayFromJson, toJson: timeOfDayToJson)
  TimeOfDay? get endTime;
  @JsonKey(name: 'city')
  String? get city;
  @JsonKey(name: 'service')
  String? get service;
  @JsonKey(name: 'datetime')
  DateTime? get datetime;

  /// Create a copy of CheckAvailabilityDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CheckAvailabilityDtoCopyWith<CheckAvailabilityDto> get copyWith =>
      _$CheckAvailabilityDtoCopyWithImpl<CheckAvailabilityDto>(
          this as CheckAvailabilityDto, _$identity);

  /// Serializes this CheckAvailabilityDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CheckAvailabilityDto &&
            (identical(other.dayOfWeek, dayOfWeek) ||
                other.dayOfWeek == dayOfWeek) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.service, service) || other.service == service) &&
            (identical(other.datetime, datetime) ||
                other.datetime == datetime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, dayOfWeek, startTime, endTime, city, service, datetime);

  @override
  String toString() {
    return 'CheckAvailabilityDto(dayOfWeek: $dayOfWeek, startTime: $startTime, endTime: $endTime, city: $city, service: $service, datetime: $datetime)';
  }
}

/// @nodoc
abstract mixin class $CheckAvailabilityDtoCopyWith<$Res> {
  factory $CheckAvailabilityDtoCopyWith(CheckAvailabilityDto value,
          $Res Function(CheckAvailabilityDto) _then) =
      _$CheckAvailabilityDtoCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'day_of_week') int? dayOfWeek,
      @JsonKey(
          name: 'start_time',
          fromJson: timeOfDayFromJson,
          toJson: timeOfDayToJson)
      TimeOfDay? startTime,
      @JsonKey(
          name: 'end_time',
          fromJson: timeOfDayFromJson,
          toJson: timeOfDayToJson)
      TimeOfDay? endTime,
      @JsonKey(name: 'city') String? city,
      @JsonKey(name: 'service') String? service,
      @JsonKey(name: 'datetime') DateTime? datetime});
}

/// @nodoc
class _$CheckAvailabilityDtoCopyWithImpl<$Res>
    implements $CheckAvailabilityDtoCopyWith<$Res> {
  _$CheckAvailabilityDtoCopyWithImpl(this._self, this._then);

  final CheckAvailabilityDto _self;
  final $Res Function(CheckAvailabilityDto) _then;

  /// Create a copy of CheckAvailabilityDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dayOfWeek = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? city = freezed,
    Object? service = freezed,
    Object? datetime = freezed,
  }) {
    return _then(_self.copyWith(
      dayOfWeek: freezed == dayOfWeek
          ? _self.dayOfWeek
          : dayOfWeek // ignore: cast_nullable_to_non_nullable
              as int?,
      startTime: freezed == startTime
          ? _self.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as TimeOfDay?,
      endTime: freezed == endTime
          ? _self.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as TimeOfDay?,
      city: freezed == city
          ? _self.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      service: freezed == service
          ? _self.service
          : service // ignore: cast_nullable_to_non_nullable
              as String?,
      datetime: freezed == datetime
          ? _self.datetime
          : datetime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CheckAvailabilityDto].
extension CheckAvailabilityDtoPatterns on CheckAvailabilityDto {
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
    TResult Function(_CheckAvailabilityDto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CheckAvailabilityDto() when $default != null:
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
    TResult Function(_CheckAvailabilityDto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CheckAvailabilityDto():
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
    TResult? Function(_CheckAvailabilityDto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CheckAvailabilityDto() when $default != null:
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
            @JsonKey(name: 'day_of_week') int? dayOfWeek,
            @JsonKey(
                name: 'start_time',
                fromJson: timeOfDayFromJson,
                toJson: timeOfDayToJson)
            TimeOfDay? startTime,
            @JsonKey(
                name: 'end_time',
                fromJson: timeOfDayFromJson,
                toJson: timeOfDayToJson)
            TimeOfDay? endTime,
            @JsonKey(name: 'city') String? city,
            @JsonKey(name: 'service') String? service,
            @JsonKey(name: 'datetime') DateTime? datetime)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CheckAvailabilityDto() when $default != null:
        return $default(_that.dayOfWeek, _that.startTime, _that.endTime,
            _that.city, _that.service, _that.datetime);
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
            @JsonKey(name: 'day_of_week') int? dayOfWeek,
            @JsonKey(
                name: 'start_time',
                fromJson: timeOfDayFromJson,
                toJson: timeOfDayToJson)
            TimeOfDay? startTime,
            @JsonKey(
                name: 'end_time',
                fromJson: timeOfDayFromJson,
                toJson: timeOfDayToJson)
            TimeOfDay? endTime,
            @JsonKey(name: 'city') String? city,
            @JsonKey(name: 'service') String? service,
            @JsonKey(name: 'datetime') DateTime? datetime)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CheckAvailabilityDto():
        return $default(_that.dayOfWeek, _that.startTime, _that.endTime,
            _that.city, _that.service, _that.datetime);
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
            @JsonKey(name: 'day_of_week') int? dayOfWeek,
            @JsonKey(
                name: 'start_time',
                fromJson: timeOfDayFromJson,
                toJson: timeOfDayToJson)
            TimeOfDay? startTime,
            @JsonKey(
                name: 'end_time',
                fromJson: timeOfDayFromJson,
                toJson: timeOfDayToJson)
            TimeOfDay? endTime,
            @JsonKey(name: 'city') String? city,
            @JsonKey(name: 'service') String? service,
            @JsonKey(name: 'datetime') DateTime? datetime)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CheckAvailabilityDto() when $default != null:
        return $default(_that.dayOfWeek, _that.startTime, _that.endTime,
            _that.city, _that.service, _that.datetime);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CheckAvailabilityDto implements CheckAvailabilityDto {
  const _CheckAvailabilityDto(
      {@JsonKey(name: 'day_of_week') this.dayOfWeek,
      @JsonKey(
          name: 'start_time',
          fromJson: timeOfDayFromJson,
          toJson: timeOfDayToJson)
      this.startTime,
      @JsonKey(
          name: 'end_time',
          fromJson: timeOfDayFromJson,
          toJson: timeOfDayToJson)
      this.endTime,
      @JsonKey(name: 'city') this.city,
      @JsonKey(name: 'service') this.service,
      @JsonKey(name: 'datetime') this.datetime});
  factory _CheckAvailabilityDto.fromJson(Map<String, dynamic> json) =>
      _$CheckAvailabilityDtoFromJson(json);

  @override
  @JsonKey(name: 'day_of_week')
  final int? dayOfWeek;
  @override
  @JsonKey(
      name: 'start_time', fromJson: timeOfDayFromJson, toJson: timeOfDayToJson)
  final TimeOfDay? startTime;
  @override
  @JsonKey(
      name: 'end_time', fromJson: timeOfDayFromJson, toJson: timeOfDayToJson)
  final TimeOfDay? endTime;
  @override
  @JsonKey(name: 'city')
  final String? city;
  @override
  @JsonKey(name: 'service')
  final String? service;
  @override
  @JsonKey(name: 'datetime')
  final DateTime? datetime;

  /// Create a copy of CheckAvailabilityDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CheckAvailabilityDtoCopyWith<_CheckAvailabilityDto> get copyWith =>
      __$CheckAvailabilityDtoCopyWithImpl<_CheckAvailabilityDto>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CheckAvailabilityDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CheckAvailabilityDto &&
            (identical(other.dayOfWeek, dayOfWeek) ||
                other.dayOfWeek == dayOfWeek) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.service, service) || other.service == service) &&
            (identical(other.datetime, datetime) ||
                other.datetime == datetime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, dayOfWeek, startTime, endTime, city, service, datetime);

  @override
  String toString() {
    return 'CheckAvailabilityDto(dayOfWeek: $dayOfWeek, startTime: $startTime, endTime: $endTime, city: $city, service: $service, datetime: $datetime)';
  }
}

/// @nodoc
abstract mixin class _$CheckAvailabilityDtoCopyWith<$Res>
    implements $CheckAvailabilityDtoCopyWith<$Res> {
  factory _$CheckAvailabilityDtoCopyWith(_CheckAvailabilityDto value,
          $Res Function(_CheckAvailabilityDto) _then) =
      __$CheckAvailabilityDtoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'day_of_week') int? dayOfWeek,
      @JsonKey(
          name: 'start_time',
          fromJson: timeOfDayFromJson,
          toJson: timeOfDayToJson)
      TimeOfDay? startTime,
      @JsonKey(
          name: 'end_time',
          fromJson: timeOfDayFromJson,
          toJson: timeOfDayToJson)
      TimeOfDay? endTime,
      @JsonKey(name: 'city') String? city,
      @JsonKey(name: 'service') String? service,
      @JsonKey(name: 'datetime') DateTime? datetime});
}

/// @nodoc
class __$CheckAvailabilityDtoCopyWithImpl<$Res>
    implements _$CheckAvailabilityDtoCopyWith<$Res> {
  __$CheckAvailabilityDtoCopyWithImpl(this._self, this._then);

  final _CheckAvailabilityDto _self;
  final $Res Function(_CheckAvailabilityDto) _then;

  /// Create a copy of CheckAvailabilityDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? dayOfWeek = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? city = freezed,
    Object? service = freezed,
    Object? datetime = freezed,
  }) {
    return _then(_CheckAvailabilityDto(
      dayOfWeek: freezed == dayOfWeek
          ? _self.dayOfWeek
          : dayOfWeek // ignore: cast_nullable_to_non_nullable
              as int?,
      startTime: freezed == startTime
          ? _self.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as TimeOfDay?,
      endTime: freezed == endTime
          ? _self.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as TimeOfDay?,
      city: freezed == city
          ? _self.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      service: freezed == service
          ? _self.service
          : service // ignore: cast_nullable_to_non_nullable
              as String?,
      datetime: freezed == datetime
          ? _self.datetime
          : datetime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
