import 'package:flutter/material.dart';
import 'package:medi/core/theme/app_color.dart';
import 'package:medi/core/theme/app_text_style.dart';
import 'package:medi/features/presentation/bottom_nav_provider.dart';
import 'package:medi/features/presentation/side_drawer.dart';
import 'package:medi/features/presentation/widget/green_service_card.dart';
import 'package:medi/features/presentation/widget/grid_card.dart';
import 'package:medi/features/presentation/widget/purple_offer_card.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Duration kAnimationDuration = Duration(milliseconds: 1200);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        drawer: SideMenu(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Builder(
            builder: (context) {
              return IconButton(
                icon: const Icon(Icons.menu, size: 28),
                onPressed: () {
                  Scaffold.of(context).openDrawer(); 
                },
              );
            },
          ),
               Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.health_and_safety,
                    color: AppColors.primaryBlue,
                    size: 24,
                  ),
                  Text(
                    "Healthy",
                    style: AppTextStyles.label.copyWith(
                      fontSize: 10,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.textPrimary, width: 1.5),
                ),
                child: const Icon(
                  Icons.mic,
                  size: 20,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
        backgroundColor: Colors.white,
        body: Column(
          children: [
             Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: kAnimationDuration,
                      curve: Curves.easeOut,
                      builder: (context, opacity, child) {
                        return Opacity(opacity: opacity, child: child);
                      },
                      child: QuickAccessGrid(),
                    ),
                    SizedBox(height: 24),
                    UploadPrescriptionSection(),
                    SizedBox(height: 24),
                    GreenServiceCard(),
                    SizedBox(height: 24),
                    TweenAnimationBuilder<Offset>(
                      tween: Tween(
                        begin: const Offset(1.0, 0.0),
                        end: Offset.zero,
                      ),
                      duration: kAnimationDuration,
                      curve: Curves.easeOut,
                      builder: (context, offset, child) {
                        return FractionalTranslation(
                          translation: offset,
                          child: child,
                        );
                      },
                      child: const PurpleOfferCard(),
                    ),
              
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

 
 
class QuickAccessGrid extends StatelessWidget {
  const QuickAccessGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: GridCard(
                label: "Questions",
                icon: Icons.help_outline_rounded,
                iconColor: Colors.teal,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GridCard(
                onTap: () => context.read<BottomNavProvider>().setIndex(1),
                label: "Reminders",
                icon: Icons.list_alt_rounded,
                iconColor: Colors.blueAccent,

              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: GridCard(
                label: "Messages",
                icon: Icons.message_outlined,
                iconColor: Colors.orange,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GridCard(
                label: "Calendar",
                icon: Icons.calendar_today_rounded,
                iconColor: AppColors.primaryBlue,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class UploadPrescriptionSection extends StatelessWidget {
  const UploadPrescriptionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "UPLOAD PRESCRIPTION",
          style: AppTextStyles.heading.copyWith(fontSize: 16),
        ),
        const SizedBox(height: 8),
        Text(
          "Upload a Prescription and Tell Us What you Need. We do the Rest.!",
          style: AppTextStyles.bodySecondary.copyWith(height: 1.4),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Flat 25% OFF ON",
                  style: AppTextStyles.label.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  "MEDICINES",
                  style: AppTextStyles.label.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () {context.read<BottomNavProvider>().setIndex(2);},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlueDark,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 12,
                ),
              ),
              child: Text(
                "ORDER NOW",
                style: AppTextStyles.button.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
