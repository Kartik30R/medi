import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medi/core/network/cloudnary_service.dart';
import 'package:medi/features/auth/data/datasource/auth_ds.dart';
import 'package:medi/features/auth/data/repository/auth_repo_impl.dart';
import 'package:medi/features/auth/domain/usecases/is_logged_in.dart';
import 'package:medi/features/auth/domain/usecases/log_out.dart';
import 'package:medi/features/auth/domain/usecases/login_usecase.dart';
import 'package:medi/features/auth/domain/usecases/signup_usecase.dart';
import 'package:medi/features/auth/presentation/provider/auth_provider.dart';
import 'package:medi/features/pharmacy/data/datasource/pharmacy_local_ds.dart';
import 'package:medi/features/pharmacy/data/repository/pharmacy_repo_impl.dart';
import 'package:medi/features/pharmacy/domain/usecases/get_pharmacy_usecase.dart';
import 'package:medi/features/pharmacy/presentation/provider/pharmacy_provider.dart';
import 'package:medi/features/presentation/bottom_nav_provider.dart';
import 'package:medi/features/presentation/splash/splash_screen.dart';
import 'package:medi/features/reminder/data/datasource/reminder_remote_ds.dart';
import 'package:medi/features/reminder/data/repository/reminder_repo_impl.dart';
import 'package:medi/features/reminder/domain/usecases/add_reminder_usecase.dart';
import 'package:medi/features/reminder/domain/usecases/get_reminder_usecase.dart';
import 'package:medi/features/reminder/presentation/provider/reminder_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            LoginUseCase(AuthRepoImpl(AuthDataSource())),
            SignupUseCase(AuthRepoImpl(AuthDataSource())),
            IsLoggedIn(AuthRepoImpl(AuthDataSource())),
            LogoutUseCase(AuthRepoImpl(AuthDataSource()))
          ),
        ),

        ChangeNotifierProvider(
          create: (_) => PharmacyProvider(
            GetPharmacyUseCase(PharmacyRepoImpl(PharmacyLocalDataSource())),
          ),
        ),

        ChangeNotifierProvider(
          create: (_) => ReminderProvider(
            AddReminderUseCase(
              ReminderRepoImpl(ReminderRemoteDataSource(), CloudinaryService()),
            ),
            GetReminderUseCase(
              ReminderRepoImpl(ReminderRemoteDataSource(), CloudinaryService()),
            ),
          ),
        ),
        ChangeNotifierProvider(create: (_) => BottomNavProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(fontFamily: GoogleFonts.inter().fontFamily),
        home: const SplashScreen(),
      ),
    );
  }
}
