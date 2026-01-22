import '../entities/user.dart';
import '../repository/auth_repo.dart';

class LoginUseCase {
  final AuthRepo repo;

  LoginUseCase(this.repo);

  Future<UserEntity> call(String email, String password) {
    return repo.login(email, password);
  }
}
