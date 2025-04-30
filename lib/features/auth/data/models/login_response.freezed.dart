// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LoginFailureResponse {
  String get detail;

  /// Create a copy of LoginFailureResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoginFailureResponseCopyWith<LoginFailureResponse> get copyWith =>
      _$LoginFailureResponseCopyWithImpl<LoginFailureResponse>(
          this as LoginFailureResponse, _$identity);

  /// Serializes this LoginFailureResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoginFailureResponse &&
            (identical(other.detail, detail) || other.detail == detail));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, detail);

  @override
  String toString() {
    return 'LoginFailureResponse(detail: $detail)';
  }
}

/// @nodoc
abstract mixin class $LoginFailureResponseCopyWith<$Res> {
  factory $LoginFailureResponseCopyWith(LoginFailureResponse value,
          $Res Function(LoginFailureResponse) _then) =
      _$LoginFailureResponseCopyWithImpl;
  @useResult
  $Res call({String detail});
}

/// @nodoc
class _$LoginFailureResponseCopyWithImpl<$Res>
    implements $LoginFailureResponseCopyWith<$Res> {
  _$LoginFailureResponseCopyWithImpl(this._self, this._then);

  final LoginFailureResponse _self;
  final $Res Function(LoginFailureResponse) _then;

  /// Create a copy of LoginFailureResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? detail = null,
  }) {
    return _then(_self.copyWith(
      detail: null == detail
          ? _self.detail
          : detail // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _LoginFailureResponse implements LoginFailureResponse {
  const _LoginFailureResponse({required this.detail});
  factory _LoginFailureResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginFailureResponseFromJson(json);

  @override
  final String detail;

  /// Create a copy of LoginFailureResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LoginFailureResponseCopyWith<_LoginFailureResponse> get copyWith =>
      __$LoginFailureResponseCopyWithImpl<_LoginFailureResponse>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LoginFailureResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LoginFailureResponse &&
            (identical(other.detail, detail) || other.detail == detail));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, detail);

  @override
  String toString() {
    return 'LoginFailureResponse(detail: $detail)';
  }
}

/// @nodoc
abstract mixin class _$LoginFailureResponseCopyWith<$Res>
    implements $LoginFailureResponseCopyWith<$Res> {
  factory _$LoginFailureResponseCopyWith(_LoginFailureResponse value,
          $Res Function(_LoginFailureResponse) _then) =
      __$LoginFailureResponseCopyWithImpl;
  @override
  @useResult
  $Res call({String detail});
}

/// @nodoc
class __$LoginFailureResponseCopyWithImpl<$Res>
    implements _$LoginFailureResponseCopyWith<$Res> {
  __$LoginFailureResponseCopyWithImpl(this._self, this._then);

  final _LoginFailureResponse _self;
  final $Res Function(_LoginFailureResponse) _then;

  /// Create a copy of LoginFailureResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? detail = null,
  }) {
    return _then(_LoginFailureResponse(
      detail: null == detail
          ? _self.detail
          : detail // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
mixin _$LoginSuccessResponse {
  @JsonKey(name: 'access_token')
  String get accessToken;
  DateTime get expiration;
  @JsonKey(name: 'user_info')
  UserModel get user;

  /// Create a copy of LoginSuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoginSuccessResponseCopyWith<LoginSuccessResponse> get copyWith =>
      _$LoginSuccessResponseCopyWithImpl<LoginSuccessResponse>(
          this as LoginSuccessResponse, _$identity);

  /// Serializes this LoginSuccessResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoginSuccessResponse &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.expiration, expiration) ||
                other.expiration == expiration) &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accessToken, expiration, user);

  @override
  String toString() {
    return 'LoginSuccessResponse(accessToken: $accessToken, expiration: $expiration, user: $user)';
  }
}

/// @nodoc
abstract mixin class $LoginSuccessResponseCopyWith<$Res> {
  factory $LoginSuccessResponseCopyWith(LoginSuccessResponse value,
          $Res Function(LoginSuccessResponse) _then) =
      _$LoginSuccessResponseCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'access_token') String accessToken,
      DateTime expiration,
      @JsonKey(name: 'user_info') UserModel user});

  $UserModelCopyWith<$Res> get user;
}

/// @nodoc
class _$LoginSuccessResponseCopyWithImpl<$Res>
    implements $LoginSuccessResponseCopyWith<$Res> {
  _$LoginSuccessResponseCopyWithImpl(this._self, this._then);

  final LoginSuccessResponse _self;
  final $Res Function(LoginSuccessResponse) _then;

  /// Create a copy of LoginSuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? expiration = null,
    Object? user = null,
  }) {
    return _then(_self.copyWith(
      accessToken: null == accessToken
          ? _self.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      expiration: null == expiration
          ? _self.expiration
          : expiration // ignore: cast_nullable_to_non_nullable
              as DateTime,
      user: null == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel,
    ));
  }

  /// Create a copy of LoginSuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res> get user {
    return $UserModelCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _LoginSuccessResponse implements LoginSuccessResponse {
  const _LoginSuccessResponse(
      {@JsonKey(name: 'access_token') required this.accessToken,
      required this.expiration,
      @JsonKey(name: 'user_info') required this.user});
  factory _LoginSuccessResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginSuccessResponseFromJson(json);

  @override
  @JsonKey(name: 'access_token')
  final String accessToken;
  @override
  final DateTime expiration;
  @override
  @JsonKey(name: 'user_info')
  final UserModel user;

  /// Create a copy of LoginSuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LoginSuccessResponseCopyWith<_LoginSuccessResponse> get copyWith =>
      __$LoginSuccessResponseCopyWithImpl<_LoginSuccessResponse>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LoginSuccessResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LoginSuccessResponse &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.expiration, expiration) ||
                other.expiration == expiration) &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accessToken, expiration, user);

  @override
  String toString() {
    return 'LoginSuccessResponse(accessToken: $accessToken, expiration: $expiration, user: $user)';
  }
}

/// @nodoc
abstract mixin class _$LoginSuccessResponseCopyWith<$Res>
    implements $LoginSuccessResponseCopyWith<$Res> {
  factory _$LoginSuccessResponseCopyWith(_LoginSuccessResponse value,
          $Res Function(_LoginSuccessResponse) _then) =
      __$LoginSuccessResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'access_token') String accessToken,
      DateTime expiration,
      @JsonKey(name: 'user_info') UserModel user});

  @override
  $UserModelCopyWith<$Res> get user;
}

/// @nodoc
class __$LoginSuccessResponseCopyWithImpl<$Res>
    implements _$LoginSuccessResponseCopyWith<$Res> {
  __$LoginSuccessResponseCopyWithImpl(this._self, this._then);

  final _LoginSuccessResponse _self;
  final $Res Function(_LoginSuccessResponse) _then;

  /// Create a copy of LoginSuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accessToken = null,
    Object? expiration = null,
    Object? user = null,
  }) {
    return _then(_LoginSuccessResponse(
      accessToken: null == accessToken
          ? _self.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      expiration: null == expiration
          ? _self.expiration
          : expiration // ignore: cast_nullable_to_non_nullable
              as DateTime,
      user: null == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel,
    ));
  }

  /// Create a copy of LoginSuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res> get user {
    return $UserModelCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

// dart format on
