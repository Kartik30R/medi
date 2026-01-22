import 'package:flutter/material.dart';
import 'package:medi/core/theme/app_color.dart';
import 'package:medi/core/theme/app_text_style.dart';

class GridCard extends StatelessWidget {
  final VoidCallback? onTap;
  final String label;
  final IconData icon;
  final Color iconColor;

  const GridCard({required this.label, required this.icon, required this.iconColor, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.textHint.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w500)),
            Icon(icon, color: iconColor, size: 22),
          ],
        ),
      ),
    );
  }
}
