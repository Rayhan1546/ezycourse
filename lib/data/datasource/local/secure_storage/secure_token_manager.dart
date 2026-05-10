import 'package:ezycourse/data/datasource/local/app_storage_manager.dart';
import 'package:ezycourse/data/datasource/local/secure_storage/secure_storage.dart';
import 'package:ezycourse/domain/entities/token_entity.dart';

class SecureTokenManager extends JsonMappableStorageManager<TokenEntity> {
  @override
  String get key => "secure_token_manager";

  @override
  StorageInterface get storage => SecureStorage();

  DateTime _parseDateTime({required String? dateTime}) {
    if (dateTime == null) {
      return DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
    }
    return DateTime.parse(dateTime).toUtc();
  }

  @override
  TokenEntity fromJson(Map<String, dynamic> json) {
    return TokenEntity(
      accessToken: json['accessToken'],
      idToken: json['idToken'],
      isGuestUser: json['isGuestUser'],
      isDialogShown: json['isDialogShown'] ?? false,
      loggedInTime: _parseDateTime(dateTime: json['loggedInTime']),
      expiresIn: json['expiresIn'],
    );
  }

  @override
  Map<String, dynamic> toJson(TokenEntity value) {
    return {
      'accessToken': value.accessToken,
      'idToken': value.idToken,
      'isGuestUser': value.isGuestUser,
      'isDialogShown': value.isDialogShown,
      'loggedInTime': value.loggedInTime.toUtc().toIso8601String(),
      'expiresIn': value.expiresIn,
    };
  }
}
