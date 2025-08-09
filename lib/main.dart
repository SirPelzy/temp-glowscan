import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:glowscan_app/core/providers/auth_provider.dart';
import 'package:glowscan_app/core/theme/app_theme.dart';
import 'package:glowscan_app/features/auth/screens/login_screen.dart';
import 'package:glowscan_app/features/common/widgets/main_navigation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:glowscan_app/features/auth/screens/onboarding_screen.dart';
import 'package:glowscan_app/features/auth/screens/splash_screen.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GlowScan',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeData,
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends ConsumerStatefulWidget {
  const AuthWrapper({super.key});

  @override
  ConsumerState<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends ConsumerState<AuthWrapper> {
  // This provider checks if onboarding has been completed.
  final Future<bool> _onboardingCompleted =
      SharedPreferences.getInstance().then((prefs) {
    return prefs.getBool('onboarding_completed') ?? false;
  });

  @override
  void initState() {
    super.initState();
    // Check the user's login status as soon as the app starts.
    ref.read(authProvider.notifier).checkAuthStatus();
  }

  @override
  Widget build(BuildContext context) {
    // This line is the key: it listens for any change to the authProvider's state.
    final isLoggedIn = ref.watch(authProvider);

    return FutureBuilder<bool>(
      future: _onboardingCompleted,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SplashScreen();
        }

        final bool onboardingCompleted = snapshot.data ?? false;

        if (onboardingCompleted) {
          // If onboarding is done, the `isLoggedIn` variable will control the screen.
          // When you log in, `isLoggedIn` becomes true, and this will rebuild to show `MainScreen`.
          // When you log out, it becomes false, showing `LoginScreen`.
          return isLoggedIn ? const MainScreen() : const LoginScreen();
        } else {
          // If onboarding has never been completed, show it.
          return const OnboardingScreen();
        }
      },
    );
  }
}
