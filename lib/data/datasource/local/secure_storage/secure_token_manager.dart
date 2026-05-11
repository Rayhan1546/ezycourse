import 'package:ezycourse/data/datasource/local/app_storage_manager.dart';
import 'package:ezycourse/data/datasource/local/secure_storage/secure_storage.dart';
import 'package:ezycourse/domain/entities/auth/token_entity.dart';

class SecureTokenManager extends JsonMappableStorageManager<TokenEntity> {
  @override
  String get key => "secure_token_manager";

  @override
  StorageInterface get storage => SecureStorage();

  @override
  TokenEntity fromJson(Map<String, dynamic> json) {
    return TokenEntity(
      type: json['type'] as String,
      token: json['token'] as String,
      loggedInTime: DateTime.parse(json['loggedInTime'] as String).toUtc(),
    );
  }

  @override
  Map<String, dynamic> toJson(TokenEntity value) {
    return {
      'type': value.type,
      'token': value.token,
      'loggedInTime': value.loggedInTime.toUtc().toIso8601String(),
    };
  }
}
