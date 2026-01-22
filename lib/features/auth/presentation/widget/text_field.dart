import 'package:flutter/material.dart';
import 'package:medi/core/theme/app_color.dart';
import 'package:medi/core/theme/app_text_style.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String title;
  final String? hintText;
  final bool isPassword;
  final Widget? prefixIcon;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.title,
    this.hintText,
    this.isPassword = false,
    this.prefixIcon,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      validator: validator,
      style: AppTextStyles.body,  
      
      decoration: InputDecoration(
         labelText: title,
        labelStyle: AppTextStyles.bodySecondary.copyWith(
          color: AppColors.textPrimary,
        ),
        
        hintText: hintText,
        hintStyle: AppTextStyles.label,

        prefixIcon: prefixIcon,
        
        floatingLabelBehavior: FloatingLabelBehavior.always,
        
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        
         enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.textPrimary),
        ),

         focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2),
        ),

         errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        
         focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
      ),
    );
  }
}