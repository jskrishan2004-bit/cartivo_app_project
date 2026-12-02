import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class RegisterUser {
  final AuthRepository repository;

  RegisterUser(this.repository);

  Future<User> call({
    required String name,
    required String email,
    required String password,
    String? role,
    String? adminKey,
  }) {
    return repository.register(
      name: name,
      email: email,
      password: password,
      role: role,
      adminKey: adminKey,
    );
  }
}
