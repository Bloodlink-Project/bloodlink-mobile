// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginFailureResponse _$LoginFailureResponseFromJson(
        Map<String, dynamic> json) =>
    _LoginFailureResponse(
      detail: json['detail'] as String,
    );

Map<String, dynamic> _$LoginFailureResponseToJson(
        _LoginFailureResponse instance) =>
    <String, dynamic>{
      'detail': instance.detail,
    };

_LoginSuccessResponse _$LoginSuccessResponseFromJson(
        Map<String, dynamic> json) =>
    _LoginSuccessResponse(
      accessToken: json['access_token'] as String,
      expiration: DateTime.parse(json['expiration'] as String),
      user: UserModel.fromJson(json['user_info'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginSuccessResponseToJson(
        _LoginSuccessResponse instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'expiration': instance.expiration.toIso8601String(),
      'user_info': instance.user,
    };
