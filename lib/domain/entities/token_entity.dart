class TokenEntity {
  final String? accessToken;
  final String? idToken;
  final bool? isGuestUser;
  final bool isDialogShown;
  final DateTime loggedInTime;
  final dynamic expiresIn;

  const TokenEntity({
    this.accessToken,
    this.idToken,
    this.isGuestUser,
    this.isDialogShown = false,
    required this.loggedInTime,
    this.expiresIn,
  });

  bool get isExpired {
    if (expiresIn == null) return true;
    final expiry = loggedInTime.add(Duration(seconds: int.tryParse('$expiresIn') ?? 0));
    return DateTime.now().toUtc().isAfter(expiry);
  }

  bool get isAuthenticated =>
      accessToken != null && accessToken!.isNotEmpty && !isExpired;

  TokenEntity copyWith({
    String? accessToken,
    String? idToken,
    bool? isGuestUser,
    bool? isDialogShown,
    DateTime? loggedInTime,
    dynamic expiresIn,
  }) {
    return TokenEntity(
      accessToken: accessToken ?? this.accessToken,
      idToken: idToken ?? this.idToken,
      isGuestUser: isGuestUser ?? this.isGuestUser,
      isDialogShown: isDialogShown ?? this.isDialogShown,
      loggedInTime: loggedInTime ?? this.loggedInTime,
      expiresIn: expiresIn ?? this.expiresIn,
    );
  }
}
