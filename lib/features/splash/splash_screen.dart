import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/theme/app_colors.dart';
import '../home/home_shell.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.preferences});
  final SharedPreferences preferences;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 1500), _continue);
  }

  void _continue() {
    if (!mounted) return;
    final seen = widget.preferences.getBool('onboarding_seen') ?? false;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, __, ___) => seen
            ? const HomeShell()
            : OnboardingScreen(preferences: widget.preferences),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFF9F1), AppColors.ivory, Color(0xFFEAD9C9)],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              bottom: -90,
              left: -50,
              right: -50,
              child: Container(
                height: 220,
                decoration: const BoxDecoration(
                  color: AppColors.burgundy,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(180)),
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.add, color: AppColors.burgundy, size: 66),
                  const SizedBox(height: 10),
                  Text('RUANG IMAN', style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: AppColors.burgundy, letterSpacing: 2)),
                  const SizedBox(height: 8),
                  Text('Tempat Bertumbuh dalam Iman', style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
            const Positioned(bottom: 32, left: 0, right: 0, child: Center(child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.gold)))),
          ],
        ),
      ),
    );
  }
}
