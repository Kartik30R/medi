import 'package:flutter/material.dart';
import 'package:medi/core/theme/app_color.dart';
import 'package:medi/core/theme/app_text_style.dart';
import 'package:medi/features/auth/presentation/screen/login_screen.dart';
import 'package:medi/features/auth/presentation/screen/screen.dart';
import 'package:medi/features/auth/presentation/widget/text_field.dart'; // Your custom widget
import 'package:medi/features/presentation/app_shell.dart';
import 'package:provider/provider.dart';
import '../provider/auth_provider.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  final TextEditingController confirmCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Register', style: AppTextStyles.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
             const Spacer(),
            Text(
              "HEALTHCARE",
              style: AppTextStyles.title.copyWith(fontSize: 32),
            ),
             const Spacer(),

             CustomTextField(
              controller: emailCtrl,
              title: "Email Id",
              prefixIcon: const Icon(Icons.email_outlined, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 20),

             CustomTextField(
              controller: passCtrl,
              title: "Password",
              isPassword: true,
              prefixIcon: const Icon(Icons.lock_outline, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 20),

             CustomTextField(
              controller: confirmCtrl,
              title: "Confirm Password",
              isPassword: true,
              prefixIcon: const Icon(Icons.lock_reset, color: AppColors.textPrimary),
            ),
            
            const SizedBox(height: 30),

             Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account? ",
                  style: AppTextStyles.bodySecondary,
                ),
                InkWell(
                  onTap: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => LoginScreen()),
                  ),
                  child: Text(
                    "Login",
                    style: AppTextStyles.button.copyWith(
                      color: AppColors.primaryBlueDark,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const Spacer(),
            
             auth.loading
                ? const CircularProgressIndicator()
                : SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () async {
                         if (passCtrl.text != confirmCtrl.text) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Passwords do not match'),
                              backgroundColor: AppColors.error,
                            ),
                          );
                          return;
                        }

                        await auth.signup(
                          emailCtrl.text.trim(),
                          passCtrl.text.trim(),
                        );

                        if (auth.isLoggedIn && context.mounted) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) =>  LoginScreen()),
                          );
                        }
                      },
                      child: Text(
                        'REGISTER',
                         style: AppTextStyles.title.copyWith(
                          color: AppColors.surface, 
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}