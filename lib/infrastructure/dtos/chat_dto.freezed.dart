// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatDto {
  @JsonKey(name: 'id')
  int? get id;
  @JsonKey(name: 'user_one')
  UserDto? get userOne;
  @JsonKey(name: 'user_two')
  UserDto? get userTwo;
  @JsonKey(name: 'user_two_id')
  int? get userTwoID;
  @JsonKey(name: 'id_firebase_chat')
  String? get idFirebaseChat;
  @JsonKey(name: 'other_user')
  UserDto? get otherUser;
  @JsonKey(name: 'appointment_id')
  int? get appointmentID;

  /// Create a copy of ChatDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatDtoCopyWith<ChatDto> get copyWith =>
      _$ChatDtoCopyWithImpl<ChatDto>(this as ChatDto, _$identity);

  /// Serializes this ChatDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatDto &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userOne, userOne) || other.userOne == userOne) &&
            (identical(other.userTwo, userTwo) || other.userTwo == userTwo) &&
            (identical(other.userTwoID, userTwoID) ||
                other.userTwoID == userTwoID) &&
            (identical(other.idFirebaseChat, idFirebaseChat) ||
                other.idFirebaseChat == idFirebaseChat) &&
            (identical(other.otherUser, otherUser) ||
                other.otherUser == otherUser) &&
            (identical(other.appointmentID, appointmentID) ||
                other.appointmentID == appointmentID));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userOne, userTwo, userTwoID,
      idFirebaseChat, otherUser, appointmentID);

  @override
  String toString() {
    return 'ChatDto(id: $id, userOne: $userOne, userTwo: $userTwo, userTwoID: $userTwoID, idFirebaseChat: $idFirebaseChat, otherUser: $otherUser, appointmentID: $appointmentID)';
  }
}

/// @nodoc
abstract mixin class $ChatDtoCopyWith<$Res> {
  factory $ChatDtoCopyWith(ChatDto value, $Res Function(ChatDto) _then) =
      _$ChatDtoCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'user_one') UserDto? userOne,
      @JsonKey(name: 'user_two') UserDto? userTwo,
      @JsonKey(name: 'user_two_id') int? userTwoID,
      @JsonKey(name: 'id_firebase_chat') String? idFirebaseChat,
      @JsonKey(name: 'other_user') UserDto? otherUser,
      @JsonKey(name: 'appointment_id') int? appointmentID});

  $UserDtoCopyWith<$Res>? get userOne;
  $UserDtoCopyWith<$Res>? get userTwo;
  $UserDtoCopyWith<$Res>? get otherUser;
}

/// @nodoc
class _$ChatDtoCopyWithImpl<$Res> implements $ChatDtoCopyWith<$Res> {
  _$ChatDtoCopyWithImpl(this._self, this._then);

  final ChatDto _self;
  final $Res Function(ChatDto) _then;

  /// Create a copy of ChatDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userOne = freezed,
    Object? userTwo = freezed,
    Object? userTwoID = freezed,
    Object? idFirebaseChat = freezed,
    Object? otherUser = freezed,
    Object? appointmentID = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      userOne: freezed == userOne
          ? _self.userOne
          : userOne // ignore: cast_nullable_to_non_nullable
              as UserDto?,
      userTwo: freezed == userTwo
          ? _self.userTwo
          : userTwo // ignore: cast_nullable_to_non_nullable
              as UserDto?,
      userTwoID: freezed == userTwoID
          ? _self.userTwoID
          : userTwoID // ignore: cast_nullable_to_non_nullable
              as int?,
      idFirebaseChat: freezed == idFirebaseChat
          ? _self.idFirebaseChat
          : idFirebaseChat // ignore: cast_nullable_to_non_nullable
              as String?,
      otherUser: freezed == otherUser
          ? _self.otherUser
          : otherUser // ignore: cast_nullable_to_non_nullable
              as UserDto?,
      appointmentID: freezed == appointmentID
          ? _self.appointmentID
          : appointmentID // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }

  /// Create a copy of ChatDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserDtoCopyWith<$Res>? get userOne {
    if (_self.userOne == null) {
      return null;
    }

    return $UserDtoCopyWith<$Res>(_self.userOne!, (value) {
      return _then(_self.copyWith(userOne: value));
    });
  }

  /// Create a copy of ChatDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserDtoCopyWith<$Res>? get userTwo {
    if (_self.userTwo == null) {
      return null;
    }

    return $UserDtoCopyWith<$Res>(_self.userTwo!, (value) {
      return _then(_self.copyWith(userTwo: value));
    });
  }

  /// Create a copy of ChatDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserDtoCopyWith<$Res>? get otherUser {
    if (_self.otherUser == null) {
      return null;
    }

    return $UserDtoCopyWith<$Res>(_self.otherUser!, (value) {
      return _then(_self.copyWith(otherUser: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ChatDto].
extension ChatDtoPatterns on ChatDto {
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
    TResult Function(_ChatDto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChatDto() when $default != null:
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
    TResult Function(_ChatDto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatDto():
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
    TResult? Function(_ChatDto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatDto() when $default != null:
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
            @JsonKey(name: 'user_one') UserDto? userOne,
            @JsonKey(name: 'user_two') UserDto? userTwo,
            @JsonKey(name: 'user_two_id') int? userTwoID,
            @JsonKey(name: 'id_firebase_chat') String? idFirebaseChat,
            @JsonKey(name: 'other_user') UserDto? otherUser,
            @JsonKey(name: 'appointment_id') int? appointmentID)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChatDto() when $default != null:
        return $default(_that.id, _that.userOne, _that.userTwo, _that.userTwoID,
            _that.idFirebaseChat, _that.otherUser, _that.appointmentID);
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
            @JsonKey(name: 'user_one') UserDto? userOne,
            @JsonKey(name: 'user_two') UserDto? userTwo,
            @JsonKey(name: 'user_two_id') int? userTwoID,
            @JsonKey(name: 'id_firebase_chat') String? idFirebaseChat,
            @JsonKey(name: 'other_user') UserDto? otherUser,
            @JsonKey(name: 'appointment_id') int? appointmentID)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatDto():
        return $default(_that.id, _that.userOne, _that.userTwo, _that.userTwoID,
            _that.idFirebaseChat, _that.otherUser, _that.appointmentID);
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
            @JsonKey(name: 'user_one') UserDto? userOne,
            @JsonKey(name: 'user_two') UserDto? userTwo,
            @JsonKey(name: 'user_two_id') int? userTwoID,
            @JsonKey(name: 'id_firebase_chat') String? idFirebaseChat,
            @JsonKey(name: 'other_user') UserDto? otherUser,
            @JsonKey(name: 'appointment_id') int? appointmentID)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatDto() when $default != null:
        return $default(_that.id, _that.userOne, _that.userTwo, _that.userTwoID,
            _that.idFirebaseChat, _that.otherUser, _that.appointmentID);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ChatDto implements ChatDto {
  const _ChatDto(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'user_one') this.userOne,
      @JsonKey(name: 'user_two') this.userTwo,
      @JsonKey(name: 'user_two_id') this.userTwoID,
      @JsonKey(name: 'id_firebase_chat') this.idFirebaseChat,
      @JsonKey(name: 'other_user') this.otherUser,
      @JsonKey(name: 'appointment_id') this.appointmentID});
  factory _ChatDto.fromJson(Map<String, dynamic> json) =>
      _$ChatDtoFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int? id;
  @override
  @JsonKey(name: 'user_one')
  final UserDto? userOne;
  @override
  @JsonKey(name: 'user_two')
  final UserDto? userTwo;
  @override
  @JsonKey(name: 'user_two_id')
  final int? userTwoID;
  @override
  @JsonKey(name: 'id_firebase_chat')
  final String? idFirebaseChat;
  @override
  @JsonKey(name: 'other_user')
  final UserDto? otherUser;
  @override
  @JsonKey(name: 'appointment_id')
  final int? appointmentID;

  /// Create a copy of ChatDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChatDtoCopyWith<_ChatDto> get copyWith =>
      __$ChatDtoCopyWithImpl<_ChatDto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChatDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChatDto &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userOne, userOne) || other.userOne == userOne) &&
            (identical(other.userTwo, userTwo) || other.userTwo == userTwo) &&
            (identical(other.userTwoID, userTwoID) ||
                other.userTwoID == userTwoID) &&
            (identical(other.idFirebaseChat, idFirebaseChat) ||
                other.idFirebaseChat == idFirebaseChat) &&
            (identical(other.otherUser, otherUser) ||
                other.otherUser == otherUser) &&
            (identical(other.appointmentID, appointmentID) ||
                other.appointmentID == appointmentID));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userOne, userTwo, userTwoID,
      idFirebaseChat, otherUser, appointmentID);

  @override
  String toString() {
    return 'ChatDto(id: $id, userOne: $userOne, userTwo: $userTwo, userTwoID: $userTwoID, idFirebaseChat: $idFirebaseChat, otherUser: $otherUser, appointmentID: $appointmentID)';
  }
}

/// @nodoc
abstract mixin class _$ChatDtoCopyWith<$Res> implements $ChatDtoCopyWith<$Res> {
  factory _$ChatDtoCopyWith(_ChatDto value, $Res Function(_ChatDto) _then) =
      __$ChatDtoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'user_one') UserDto? userOne,
      @JsonKey(name: 'user_two') UserDto? userTwo,
      @JsonKey(name: 'user_two_id') int? userTwoID,
      @JsonKey(name: 'id_firebase_chat') String? idFirebaseChat,
      @JsonKey(name: 'other_user') UserDto? otherUser,
      @JsonKey(name: 'appointment_id') int? appointmentID});

  @override
  $UserDtoCopyWith<$Res>? get userOne;
  @override
  $UserDtoCopyWith<$Res>? get userTwo;
  @override
  $UserDtoCopyWith<$Res>? get otherUser;
}

/// @nodoc
class __$ChatDtoCopyWithImpl<$Res> implements _$ChatDtoCopyWith<$Res> {
  __$ChatDtoCopyWithImpl(this._self, this._then);

  final _ChatDto _self;
  final $Res Function(_ChatDto) _then;

  /// Create a copy of ChatDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? userOne = freezed,
    Object? userTwo = freezed,
    Object? userTwoID = freezed,
    Object? idFirebaseChat = freezed,
    Object? otherUser = freezed,
    Object? appointmentID = freezed,
  }) {
    return _then(_ChatDto(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      userOne: freezed == userOne
          ? _self.userOne
          : userOne // ignore: cast_nullable_to_non_nullable
              as UserDto?,
      userTwo: freezed == userTwo
          ? _self.userTwo
          : userTwo // ignore: cast_nullable_to_non_nullable
              as UserDto?,
      userTwoID: freezed == userTwoID
          ? _self.userTwoID
          : userTwoID // ignore: cast_nullable_to_non_nullable
              as int?,
      idFirebaseChat: freezed == idFirebaseChat
          ? _self.idFirebaseChat
          : idFirebaseChat // ignore: cast_nullable_to_non_nullable
              as String?,
      otherUser: freezed == otherUser
          ? _self.otherUser
          : otherUser // ignore: cast_nullable_to_non_nullable
              as UserDto?,
      appointmentID: freezed == appointmentID
          ? _self.appointmentID
          : appointmentID // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }

  /// Create a copy of ChatDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserDtoCopyWith<$Res>? get userOne {
    if (_self.userOne == null) {
      return null;
    }

    return $UserDtoCopyWith<$Res>(_self.userOne!, (value) {
      return _then(_self.copyWith(userOne: value));
    });
  }

  /// Create a copy of ChatDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserDtoCopyWith<$Res>? get userTwo {
    if (_self.userTwo == null) {
      return null;
    }

    return $UserDtoCopyWith<$Res>(_self.userTwo!, (value) {
      return _then(_self.copyWith(userTwo: value));
    });
  }

  /// Create a copy of ChatDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserDtoCopyWith<$Res>? get otherUser {
    if (_self.otherUser == null) {
      return null;
    }

    return $UserDtoCopyWith<$Res>(_self.otherUser!, (value) {
      return _then(_self.copyWith(otherUser: value));
    });
  }
}

// dart format on
