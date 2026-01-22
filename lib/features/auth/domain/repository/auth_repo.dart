import '../entities/user.dart';

abstract class AuthRepo {
  bool isLoggedIn();
  Future<UserEntity> login(String email, String password);
  Future<UserEntity> signup(String email, String password);
  Future<void> logout();
}
