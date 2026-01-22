import '../entities/user.dart';
import '../repository/auth_repo.dart';

class SignupUseCase {
  final AuthRepo repo;

  SignupUseCase(this.repo);

  Future<UserEntity> call(String email, String password) {
    return repo.signup(email, password);
  }
}
