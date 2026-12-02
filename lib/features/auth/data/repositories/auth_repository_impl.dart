import '../../domain/entities/user.dart';
import '../../domain/entities/auth_tokens.dart';
import '../../domain/repositories/auth_repository.dart';

import '../../../../core/storage/token_storage.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final TokenStorage tokenStorage;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.tokenStorage,
  });

  @override
  Future<User> register({
    required String name,
    required String email,
    required String password,
    String? role,
    String? adminKey,
  }) async {
    final result = await remoteDataSource.register(
      name: name,
      email: email,
      password: password,
      role: role,
      adminKey: adminKey,
    );

    await _saveTokens(result.tokens);

    return result.user;
  }

  @override
  Future<User> login({
    required String email,
    required String password,
  }) async {
    final result = await remoteDataSource.login(
      email: email,
      password: password,
    );

    await _saveTokens(result.tokens);

    return result.user;
  }

  @override
  Future<AuthTokens> refreshTokens() async {
    final refreshToken = await tokenStorage.getRefreshToken();

    if (refreshToken == null || refreshToken.isEmpty) {
      throw Exception('Refresh token not found');
    }

    final result = await remoteDataSource.refreshTokens(
      refreshToken,
    );

    await _saveTokens(result);

    return result;
  }

  @override
  Future<User> getCurrentUser() {
    return remoteDataSource.getCurrentUser();
  }

  @override
  Future<void> logout() async {
    try {
      await remoteDataSource.logout();
    } finally {
      await tokenStorage.clearTokens();
    }
  }

  @override
  Future<AuthTokens> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final result = await remoteDataSource.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );

    await _saveTokens(result);

    return result;
  }

  @override
  Future<void> forgotPassword({
    required String email,
  }) {
    return remoteDataSource.forgotPassword(email: email);
  }

  @override
  Future<User> updateProfile({
    required String name,
  }) {
    return remoteDataSource.updateProfile(name: name);
  }

  Future<void> _saveTokens(AuthTokens tokens) async {
    await tokenStorage.saveTokens(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
    );
  }
}
