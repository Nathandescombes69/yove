// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_exist_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatExistDto {
  @JsonKey(name: 'result')
  bool? get result;
  @JsonKey(name: 'chat')
  ChatDto? get chat;

  /// Create a copy of ChatExistDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChatExistDtoCopyWith<ChatExistDto> get copyWith =>
      _$ChatExistDtoCopyWithImpl<ChatExistDto>(
          this as ChatExistDto, _$identity);

  /// Serializes this ChatExistDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatExistDto &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.chat, chat) || other.chat == chat));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, result, chat);

  @override
  String toString() {
    return 'ChatExistDto(result: $result, chat: $chat)';
  }
}

/// @nodoc
abstract mixin class $ChatExistDtoCopyWith<$Res> {
  factory $ChatExistDtoCopyWith(
          ChatExistDto value, $Res Function(ChatExistDto) _then) =
      _$ChatExistDtoCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'result') bool? result,
      @JsonKey(name: 'chat') ChatDto? chat});

  $ChatDtoCopyWith<$Res>? get chat;
}

/// @nodoc
class _$ChatExistDtoCopyWithImpl<$Res> implements $ChatExistDtoCopyWith<$Res> {
  _$ChatExistDtoCopyWithImpl(this._self, this._then);

  final ChatExistDto _self;
  final $Res Function(ChatExistDto) _then;

  /// Create a copy of ChatExistDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? result = freezed,
    Object? chat = freezed,
  }) {
    return _then(_self.copyWith(
      result: freezed == result
          ? _self.result
          : result // ignore: cast_nullable_to_non_nullable
              as bool?,
      chat: freezed == chat
          ? _self.chat
          : chat // ignore: cast_nullable_to_non_nullable
              as ChatDto?,
    ));
  }

  /// Create a copy of ChatExistDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChatDtoCopyWith<$Res>? get chat {
    if (_self.chat == null) {
      return null;
    }

    return $ChatDtoCopyWith<$Res>(_self.chat!, (value) {
      return _then(_self.copyWith(chat: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ChatExistDto].
extension ChatExistDtoPatterns on ChatExistDto {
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
    TResult Function(_ChatExistDto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChatExistDto() when $default != null:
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
    TResult Function(_ChatExistDto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatExistDto():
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
    TResult? Function(_ChatExistDto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatExistDto() when $default != null:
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
    TResult Function(@JsonKey(name: 'result') bool? result,
            @JsonKey(name: 'chat') ChatDto? chat)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChatExistDto() when $default != null:
        return $default(_that.result, _that.chat);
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
    TResult Function(@JsonKey(name: 'result') bool? result,
            @JsonKey(name: 'chat') ChatDto? chat)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatExistDto():
        return $default(_that.result, _that.chat);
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
    TResult? Function(@JsonKey(name: 'result') bool? result,
            @JsonKey(name: 'chat') ChatDto? chat)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChatExistDto() when $default != null:
        return $default(_that.result, _that.chat);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ChatExistDto implements ChatExistDto {
  const _ChatExistDto(
      {@JsonKey(name: 'result') this.result, @JsonKey(name: 'chat') this.chat});
  factory _ChatExistDto.fromJson(Map<String, dynamic> json) =>
      _$ChatExistDtoFromJson(json);

  @override
  @JsonKey(name: 'result')
  final bool? result;
  @override
  @JsonKey(name: 'chat')
  final ChatDto? chat;

  /// Create a copy of ChatExistDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChatExistDtoCopyWith<_ChatExistDto> get copyWith =>
      __$ChatExistDtoCopyWithImpl<_ChatExistDto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChatExistDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChatExistDto &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.chat, chat) || other.chat == chat));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, result, chat);

  @override
  String toString() {
    return 'ChatExistDto(result: $result, chat: $chat)';
  }
}

/// @nodoc
abstract mixin class _$ChatExistDtoCopyWith<$Res>
    implements $ChatExistDtoCopyWith<$Res> {
  factory _$ChatExistDtoCopyWith(
          _ChatExistDto value, $Res Function(_ChatExistDto) _then) =
      __$ChatExistDtoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'result') bool? result,
      @JsonKey(name: 'chat') ChatDto? chat});

  @override
  $ChatDtoCopyWith<$Res>? get chat;
}

/// @nodoc
class __$ChatExistDtoCopyWithImpl<$Res>
    implements _$ChatExistDtoCopyWith<$Res> {
  __$ChatExistDtoCopyWithImpl(this._self, this._then);

  final _ChatExistDto _self;
  final $Res Function(_ChatExistDto) _then;

  /// Create a copy of ChatExistDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? result = freezed,
    Object? chat = freezed,
  }) {
    return _then(_ChatExistDto(
      result: freezed == result
          ? _self.result
          : result // ignore: cast_nullable_to_non_nullable
              as bool?,
      chat: freezed == chat
          ? _self.chat
          : chat // ignore: cast_nullable_to_non_nullable
              as ChatDto?,
    ));
  }

  /// Create a copy of ChatExistDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChatDtoCopyWith<$Res>? get chat {
    if (_self.chat == null) {
      return null;
    }

    return $ChatDtoCopyWith<$Res>(_self.chat!, (value) {
      return _then(_self.copyWith(chat: value));
    });
  }
}

// dart format on
