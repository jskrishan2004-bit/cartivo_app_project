import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';

  final FlutterSecureStorage storage;

  TokenStorage(this.storage);

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await storage.write(
      key: _accessTokenKey,
      value: accessToken,
    );

    await storage.write(
      key: _refreshTokenKey,
      value: refreshToken,
    );
  }

  Future<String?> getAccessToken() {
    return storage.read(key: _accessTokenKey);
  }

  Future<String?> getRefreshToken() {
    return storage.read(key: _refreshTokenKey);
  }

  Future<void> clearTokens() async {
    await storage.delete(key: _accessTokenKey);
    await storage.delete(key: _refreshTokenKey);
  }

  Future<bool> get hasTokens async {
    final access = await getAccessToken();
    final refresh = await getRefreshToken();

    return access != null &&
        access.isNotEmpty &&
        refresh != null &&
        refresh.isNotEmpty;
  }
}
