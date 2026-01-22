import 'package:flutter/material.dart';
import 'package:medi/features/pharmacy/presentation/screen/pharmacy_screen.dart';
import 'package:medi/features/presentation/bottom_nav_provider.dart';
import 'package:medi/features/presentation/home_screen.dart';
import 'package:medi/features/reminder/presentation/screen/reminder_screen.dart';
import 'package:provider/provider.dart';
 
class AppShell extends StatelessWidget {  
  const AppShell({super.key});

  final pages = const [
    HomeScreen(),
    ReminderScreen(),
    PharmacyScreen(),
  ];

  @override
  Widget build(BuildContext context) {
     final navProvider = context.watch<BottomNavProvider>();

    return Scaffold(
      body: pages[navProvider.currentIndex],  
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navProvider.currentIndex,  
        onTap: (i) => navProvider.setIndex(i),   
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.alarm), label: 'Reminder'),
          BottomNavigationBarItem(icon: Icon(Icons.local_pharmacy), label: 'Pharmacy'),
        ],
      ),
    );
  }
}