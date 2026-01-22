import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:medi/core/theme/app_color.dart';
import 'package:medi/core/theme/app_text_style.dart';
import 'package:medi/features/auth/presentation/provider/auth_provider.dart';
import 'package:medi/features/auth/presentation/screen/login_screen.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
           UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: AppColors.primaryBlue),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 40, color: AppColors.primaryBlue),
            ),
            accountName: Text(
             context.read<AuthProvider>().user?.email?? "User Name",
              style: AppTextStyles.body.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
            ), accountEmail: null,
           
          ),

           ListTile(
            leading: const Icon(Icons.home_outlined, color: AppColors.textSecondary),
            title: Text("Home", style: AppTextStyles.body),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.person_outline, color: AppColors.textSecondary),
            title: Text("Profile", style: AppTextStyles.body),
            onTap: () {},
          ),
          
          const Spacer(),  
          
          const Divider(),
          
           ListTile(
            leading: const Icon(Icons.logout, color: AppColors.error),
            title: Text(
              "Logout",
              style: AppTextStyles.body.copyWith(
                color: AppColors.error,
                fontWeight: FontWeight.w600,
              ),
            ),
            onTap: () async {
               await context.read<AuthProvider>().logout();

              if (context.mounted) {
                 Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                  (route) => false,
                );
              }
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}