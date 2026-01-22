
import 'package:flutter/material.dart';
import 'package:medi/core/theme/app_color.dart';
import 'package:medi/core/theme/app_text_style.dart';

class PurpleOfferCard extends StatelessWidget {
  const PurpleOfferCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color:AppColors.promoPurple,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  RotatedBox(quarterTurns: 3, child: Text("UPTO", style: AppTextStyles.heading.copyWith(fontWeight: FontWeight.bold))),
                  const SizedBox(width: 4),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("80 %", style: AppTextStyles.title.copyWith(fontSize: 32, fontWeight: FontWeight.bold)),
                        Text("offer", style: AppTextStyles.heading),
                    ],
                  ),
                ],
              ),
             
              const SizedBox(height: 4),
              Text("On Health Products", style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlueDark,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                ),
                child: Text("SHOP NOW", style: AppTextStyles.button),
              )
            ],
          ),
            Positioned(
            right: 0,
            bottom: 0,
            top: 0,
            child: SizedBox(child: Image.asset("assets/medicine.png")),
          )
        ],
      ),
    );
  }
}

 