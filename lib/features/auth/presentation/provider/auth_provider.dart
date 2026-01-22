import 'package:flutter/material.dart';
import 'package:medi/features/auth/domain/usecases/log_out.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/is_logged_in.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/signup_usecase.dart';

class AuthProvider extends ChangeNotifier {
  final LoginUseCase loginUseCase;
  final SignupUseCase signupUseCase;
  final IsLoggedIn isLoggedInUseCase;
  final LogoutUseCase logoutUseCase;

  AuthProvider(
    this.loginUseCase,
    this.signupUseCase,
    this.isLoggedInUseCase,
    this.logoutUseCase,
  );

  UserEntity? user;
  bool loading = false;

  bool get isLoggedIn => isLoggedInUseCase();

  Future<void> login(String email, String password) async {
    loading = true;
    notifyListeners();

    user = await loginUseCase(email, password);

    loading = false;
    notifyListeners();
  }

  Future<void> signup(String email, String password) async {
    loading = true;
    notifyListeners();

    user = await signupUseCase(email, password);

    loading = false;
    notifyListeners();
  }

    Future<void> logout() async {
    await logoutUseCase;
    notifyListeners();
  }
  

}
