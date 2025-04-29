import 'package:freezed_annotation/freezed_annotation.dart';

import 'user_model.dart';

part 'login_response.freezed.dart';
part 'login_response.g.dart';

@freezed
abstract class LoginFailureResponse with _$LoginFailureResponse {
  const factory LoginFailureResponse({
    required String detail,
  }) = _LoginFailureResponse;

  factory LoginFailureResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginFailureResponseFromJson(json);
}

@freezed
abstract class LoginSuccessResponse with _$LoginSuccessResponse {
  const factory LoginSuccessResponse({
    @JsonKey(name: 'access_token') required String accessToken,
    required DateTime expiration,
    @JsonKey(name: 'user_info') required UserModel user,
  }) = _LoginSuccessResponse;

  factory LoginSuccessResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginSuccessResponseFromJson(json);
}
