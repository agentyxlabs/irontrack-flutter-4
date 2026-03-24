import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:irontrack/theme/app_theme.dart';

// Placeholder: Assume auth_providers.dart exists at this path for compilation
// lib/presentation/auth/providers/auth_providers.dart
// (AuthNotifier and authNotifierProvider definitions are assumed from main.dart's internal modification)
// For actual runtime, you need the AuthNotifier/Provider as defined in the main.dart internal comment block.
import 'package:irontrack/presentation/auth/providers/auth_providers.dart';


class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  void _navigateToNextScreen() async {
    // This delay is primarily for demonstration;
    // GoRouter's redirect logic handles the actual navigation based on auth state.
    await Future.delayed(const Duration(seconds: 3));
    // The GoRouter's redirect listener (GoRouterRefreshStream) will handle
    // where to go next based on isAuthenticated and isOnboardingCompleted.
    // No explicit context.go() needed here directly, as redirect will catch the state.
    // However, for explicit control or if GoRouter fails for some edge cases,
    // one might add a context.go('/login') or context.go('/home') here.
    // For now, relying solely on GoRouter redirect logic after splash.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Dark background as per theme
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Placeholder for app logo
            Image.asset(
              'assets/logo.png', // Ensure you have this asset
              width: 150,
              height: 150,
            ),
            const SizedBox(height: 24),
            Text(
              'IronTrack',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: AppTheme.primaryRed,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            Text(
              'Your Journey to Strength',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.white70,
                  ),
            ),
            const SizedBox(height: 48),
            // CircularProgressIndicator(
            //   valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryRed),
            // ),
          ],
        ),
      ),
    );
  }
}