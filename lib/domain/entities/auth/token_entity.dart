class TokenEntity {
  final String type;
  final String token;
  final DateTime loggedInTime;

  const TokenEntity({
    required this.type,
    required this.token,
    required this.loggedInTime,
  });

  bool get isAuthenticated => token.isNotEmpty;

  String get bearerToken => '$type $token';

  TokenEntity copyWith({String? type, String? token, DateTime? loggedInTime}) {
    return TokenEntity(
      type: type ?? this.type,
      token: token ?? this.token,
      loggedInTime: loggedInTime ?? this.loggedInTime,
    );
  }
}
