import '../../domain/entities/user.dart';
import '../../domain/repository/auth_repo.dart';
import '../datasource/auth_ds.dart';
import '../model/user_model.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthDataSource dataSource;

  AuthRepoImpl(this.dataSource);


  @override
  bool isLoggedIn() {
    return dataSource.currentUser != null;
  }

  @override
  Future<UserEntity> login(String email, String password) async {
    final cred = await dataSource.login(email, password);
    return UserModel.fromFirebaseUser(cred.user);
  }

  @override
  Future<UserEntity> signup(String email, String password) async {
    final cred = await dataSource.signup(email, password);
    return UserModel.fromFirebaseUser(cred.user);
  }

  @override
  Future<void> logout() {
    return dataSource.logout();
  }
}
