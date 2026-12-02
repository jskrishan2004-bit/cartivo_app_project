import '../entities/auth_tokens.dart';
import '../repositories/auth_repository.dart';

class RefreshTokens {
  final AuthRepository repository;

  RefreshTokens(this.repository);

  Future<AuthTokens> call() {
    return repository.refreshTokens();
  }
}
