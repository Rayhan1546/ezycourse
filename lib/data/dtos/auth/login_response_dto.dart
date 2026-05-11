import 'package:ezycourse/domain/entities/auth/token_entity.dart';

class LoginResponseDto {
  final String type;
  final String token;

  const LoginResponseDto({required this.type, required this.token});

  factory LoginResponseDto.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>?;
    
    if (data != null) {
      return LoginResponseDto(
        type: data['type'] as String? ?? 'Bearer',
        token: data['token'] as String? ?? data['access_token'] as String,
      );
    }
    
    return LoginResponseDto(
      type: json['type'] as String? ?? 'Bearer',
      token: json['token'] as String? ?? json['access_token'] as String,
    );
  }

  TokenEntity toEntity() => TokenEntity(
    type: type,
    token: token,
    loggedInTime: DateTime.now().toUtc(),
  );
}
