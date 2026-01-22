
import 'package:flutter/material.dart';
import 'package:medi/core/theme/app_color.dart';
import 'package:medi/core/theme/app_text_style.dart';

class GreenServiceCard extends StatelessWidget {
  const GreenServiceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.accentTealLight,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Get the Best\nMedical Service", style: AppTextStyles.heading.copyWith(height: 1.2)),
                const SizedBox(height: 8),
                Text(
                  "Rem illum facere quo corporis Quis in saepe itaque ut quos pariatur.",
                  style: AppTextStyles.label.copyWith(color: Colors.black87, fontSize: 10),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child:Image.asset("assets/doctorimage.png"), 
          )
        ],
      ),
    );
  }
}
 