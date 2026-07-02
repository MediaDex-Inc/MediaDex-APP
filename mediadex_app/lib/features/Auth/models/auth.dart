import 'package:freezed_annotation/freezed_annotation.dart';
part 'auth.freezed.dart';
part 'auth.g.dart';

@freezed
abstract class Auth with _$Auth {
  factory Auth({
    @JsonKey(name: "access_token") required String accessToken,
    @JsonKey(name: "refresh_token") required String refreshToken,
    @JsonKey(name: "token_type") required String tokenType,
    }) = _Auth;

    factory Auth.fromJson(Map<String, dynamic> json) => _$AuthFromJson(json);
}