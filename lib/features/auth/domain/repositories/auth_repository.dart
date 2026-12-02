import '../entities/user.dart';
import '../entities/auth_tokens.dart';

abstract class AuthRepository {
  Future<User> register({
    required String name,
    required String email,
    required String password,
    String? role,
    String? adminKey,
  });

  Future<User> login({
    required String email,
    required String password,
  });

  Future<AuthTokens> refreshTokens();

  Future<User> getCurrentUser();

  Future<void> logout();

  Future<AuthTokens> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  Future<void> forgotPassword({
    required String email,
  });

  Future<User> updateProfile({
    required String name,
  });
}

