import 'package:ezycourse/domain/entities/token_entity.dart';

class LoginResponseDto {
  final String type;
  final String token;

  const LoginResponseDto({required this.type, required this.token});

  factory LoginResponseDto.fromJson(Map<String, dynamic> json) {
    return LoginResponseDto(
      type: json['type'] as String,
      token: json['token'] as String,
    );
  }

  TokenEntity toEntity() => TokenEntity(
    type: type,
    token: token,
    loggedInTime: DateTime.now().toUtc(),
  );
}
