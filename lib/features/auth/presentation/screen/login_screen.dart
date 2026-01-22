import 'package:flutter/material.dart';
import 'package:medi/core/theme/app_color.dart';
import 'package:medi/core/theme/app_text_style.dart';
import 'package:medi/features/auth/presentation/screen/register_screen.dart';
import 'package:medi/features/auth/presentation/screen/screen.dart';
import 'package:medi/features/auth/presentation/widget/text_field.dart';
import 'package:medi/features/presentation/app_shell.dart';
import 'package:provider/provider.dart';
import '../provider/auth_provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Login', style: AppTextStyles.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Spacer(),
            Text("HEALTHCARE",style: AppTextStyles.title.copyWith(fontSize: 32),),
            Spacer(),
            CustomTextField(
              controller: emailCtrl,
              title: "Email Id",
              prefixIcon: Icon(
                Icons.email_outlined,
                color: AppColors.textPrimary,
              ),
            ),

            const SizedBox(height: 20),

            CustomTextField(
              controller: passCtrl,
              title: "Password",
              isPassword: true,
              prefixIcon: Icon(
                Icons.lock_outline,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
           Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},  
                child: Text(
                  "Forget Password?",
                  style: AppTextStyles.button.copyWith(
                    color: AppColors.primaryBlueDark,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't Have an Account : ",
                    style: AppTextStyles.button.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  InkWell(
                    onTap: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => RegisterScreen()),
                    ),
                    child: Text(
                      "Click here to register",
                      style: AppTextStyles.button.copyWith(
                        color: AppColors.primaryBlueDark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 50,),
            Spacer(),
            auth.loading
                ? const CircularProgressIndicator()
                : Container(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ButtonStyle(
                        shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius:BorderRadiusGeometry.circular(8) )),
                        backgroundColor: WidgetStateProperty.all(
                          AppColors.primaryBlue,
                        ),
                      ),
                      onPressed: () async {
                        await auth.login(emailCtrl.text, passCtrl.text);
                        if (auth.isLoggedIn) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const Screen()),
                          );
                        }
                      },
                      child: Text(
                        'LOGIN',
                        style: AppTextStyles.title.copyWith(
                          color: AppColors.background,
                        ),
                      ),
                    ),
                  ),
                  Spacer(),
          ],
        ),
      ),
    );
  }
}
