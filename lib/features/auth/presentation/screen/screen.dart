import 'package:flutter/material.dart';
import 'package:medi/features/presentation/app_shell.dart';
 import 'package:page_transition/page_transition.dart';

class Screen extends StatefulWidget {
  const Screen({super.key});

  @override
  State<Screen> createState() => _ScreenState();
}

class _ScreenState extends State<Screen> {
  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() async {
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      Navigator.pushReplacement(
        context,
        PageTransition(
          type: PageTransitionType.topToBottom,
          duration: const Duration(milliseconds: 600),
          child: const AppShell(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child:Image.asset("assets/screen.png")));
  }
}
