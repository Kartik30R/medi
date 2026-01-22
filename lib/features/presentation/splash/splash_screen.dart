import 'package:flutter/material.dart';
import 'package:medi/core/theme/app_color.dart';
import 'package:medi/core/theme/app_text_style.dart';
import 'package:medi/features/auth/presentation/provider/auth_provider.dart';
import 'package:medi/features/auth/presentation/screen/login_screen.dart';
import 'package:medi/features/presentation/app_shell.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool expanded = false;
  
   static const _animationDuration = Duration(milliseconds: 500);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAnimation();
    });
  }

  void _startAnimation() async {
     setState(() => expanded = true);

     await Future.delayed(_animationDuration);

    if (!mounted) return;

     final loggedIn = context.read<AuthProvider>().isLoggedIn;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => loggedIn ? const AppShell() : LoginScreen(),

      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
       backgroundColor: Colors.white, 
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedContainer(
              duration: _animationDuration,
              curve: Curves.easeInOut,
              
               width: expanded ? size.width : 200,
              height: expanded ? size.height : 200,
              
              decoration: BoxDecoration(
                color: AppColors.primaryBlue,
                
                
                borderRadius: expanded 
                    ? BorderRadius.circular(200) 
                    : BorderRadius.circular(200), 
              ),
            ),
            
            AnimatedOpacity(
               duration: const Duration(seconds: 1),
              opacity: expanded ? 0 : 1,
              child: Text(
                'Healthcare',
                style: AppTextStyles.title.copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}