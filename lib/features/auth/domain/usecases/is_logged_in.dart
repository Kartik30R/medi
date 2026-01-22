import '../repository/auth_repo.dart';

class IsLoggedIn {
  final AuthRepo repo;

  IsLoggedIn(this.repo);

  bool call() {
    return repo.isLoggedIn();
  }
}
