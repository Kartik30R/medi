import '../entities/user.dart';
import '../repository/auth_repo.dart';

class LogoutUseCase {
  final AuthRepo repo;

  LogoutUseCase(this.repo);

  Future<void> call(String email, String password) {
    return repo.logout();
  }
}
