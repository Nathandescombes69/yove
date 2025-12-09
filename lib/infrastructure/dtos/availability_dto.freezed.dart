// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'availability_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AvailabilityDto {
  @JsonKey(name: 'id')
  int? get id;
  @JsonKey(name: 'day_of_week')
  int? get dayOfWeek;
  @JsonKey(
      name: 'start_time', fromJson: timeOfDayFromJson, toJson: timeOfDayToJson)
  TimeOfDay? get startTime;
  @JsonKey(
      name: 'end_time', fromJson: timeOfDayFromJson, toJson: timeOfDayToJson)
  TimeOfDay? get endTime;

  /// Create a copy of AvailabilityDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AvailabilityDtoCopyWith<AvailabilityDto> get copyWith =>
      _$AvailabilityDtoCopyWithImpl<AvailabilityDto>(
          this as AvailabilityDto, _$identity);

  /// Serializes this AvailabilityDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AvailabilityDto &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.dayOfWeek, dayOfWeek) ||
                other.dayOfWeek == dayOfWeek) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, dayOfWeek, startTime, endTime);

  @override
  String toString() {
    return 'AvailabilityDto(id: $id, dayOfWeek: $dayOfWeek, startTime: $startTime, endTime: $endTime)';
  }
}

/// @nodoc
abstract mixin class $AvailabilityDtoCopyWith<$Res> {
  factory $AvailabilityDtoCopyWith(
          AvailabilityDto value, $Res Function(AvailabilityDto) _then) =
      _$AvailabilityDtoCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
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
      TimeOfDay? endTime});
}

/// @nodoc
class _$AvailabilityDtoCopyWithImpl<$Res>
    implements $AvailabilityDtoCopyWith<$Res> {
  _$AvailabilityDtoCopyWithImpl(this._self, this._then);

  final AvailabilityDto _self;
  final $Res Function(AvailabilityDto) _then;

  /// Create a copy of AvailabilityDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? dayOfWeek = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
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
    ));
  }
}

/// Adds pattern-matching-related methods to [AvailabilityDto].
extension AvailabilityDtoPatterns on AvailabilityDto {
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
    TResult Function(_AvailabilityDto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AvailabilityDto() when $default != null:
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
    TResult Function(_AvailabilityDto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AvailabilityDto():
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
    TResult? Function(_AvailabilityDto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AvailabilityDto() when $default != null:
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
            TimeOfDay? endTime)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AvailabilityDto() when $default != null:
        return $default(
            _that.id, _that.dayOfWeek, _that.startTime, _that.endTime);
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
            TimeOfDay? endTime)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AvailabilityDto():
        return $default(
            _that.id, _that.dayOfWeek, _that.startTime, _that.endTime);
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
            TimeOfDay? endTime)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AvailabilityDto() when $default != null:
        return $default(
            _that.id, _that.dayOfWeek, _that.startTime, _that.endTime);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AvailabilityDto implements AvailabilityDto {
  const _AvailabilityDto(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'day_of_week') this.dayOfWeek,
      @JsonKey(
          name: 'start_time',
          fromJson: timeOfDayFromJson,
          toJson: timeOfDayToJson)
      this.startTime,
      @JsonKey(
          name: 'end_time',
          fromJson: timeOfDayFromJson,
          toJson: timeOfDayToJson)
      this.endTime});
  factory _AvailabilityDto.fromJson(Map<String, dynamic> json) =>
      _$AvailabilityDtoFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int? id;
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

  /// Create a copy of AvailabilityDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AvailabilityDtoCopyWith<_AvailabilityDto> get copyWith =>
      __$AvailabilityDtoCopyWithImpl<_AvailabilityDto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AvailabilityDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AvailabilityDto &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.dayOfWeek, dayOfWeek) ||
                other.dayOfWeek == dayOfWeek) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, dayOfWeek, startTime, endTime);

  @override
  String toString() {
    return 'AvailabilityDto(id: $id, dayOfWeek: $dayOfWeek, startTime: $startTime, endTime: $endTime)';
  }
}

/// @nodoc
abstract mixin class _$AvailabilityDtoCopyWith<$Res>
    implements $AvailabilityDtoCopyWith<$Res> {
  factory _$AvailabilityDtoCopyWith(
          _AvailabilityDto value, $Res Function(_AvailabilityDto) _then) =
      __$AvailabilityDtoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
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
      TimeOfDay? endTime});
}

/// @nodoc
class __$AvailabilityDtoCopyWithImpl<$Res>
    implements _$AvailabilityDtoCopyWith<$Res> {
  __$AvailabilityDtoCopyWithImpl(this._self, this._then);

  final _AvailabilityDto _self;
  final $Res Function(_AvailabilityDto) _then;

  /// Create a copy of AvailabilityDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? dayOfWeek = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
  }) {
    return _then(_AvailabilityDto(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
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
    ));
  }
}

// dart format on
