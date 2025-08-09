// lib/features/auth/screens/settings_screen.dart
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Add this import
import 'package:glowscan_app/features/common/widgets/main_navigation.dart'; // Import for the provider
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glowscan_app/core/providers/auth_provider.dart';
import 'package:glowscan_app/core/theme/app_theme.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            icon: SvgPicture.asset('assets/images/arrow-left.svg'),
            onPressed: () {
              ref.read(mainScreenIndexProvider.notifier).state = 0;
            }),
        title: const Text('Settings', style: AppTheme.heading2),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        children: [
          const _SettingsSectionHeader(title: 'Account'),
          _SettingsTile(
            isProfile: true,
            imageUrl:
                'https://lh3.googleusercontent.com/aida-public/AB6AXuCkZK9U5r1V2nco2ftw8N1CCEI4ycET2yV_d0QwyE_iVRrGCCfmuYkR60KfYgq2MNAHrtDIgX6rR3j06YDQ_RtYNRn4m2PycW6gv_Lu-Mmr9bMizzZdDOEw3Szec9pE34IvM4X6hJdamRWbl9UYjVYdhQQXX-OXwwOj86_GME4M31IwxyShaZB8HibVDHT_JdQg5HDW2mhNMIWIXdyFSXkP9PP4HWcubo1kpIwgEUx7n8Uj5MITst6_Zv0USd1pVrJk3BQdhvdAo8Wr',
            title: 'Profile',
            subtitle: 'View and edit your profile',
            onTap: () {/* TODO: Navigate to Profile Screen */},
          ),
          _SettingsTile(
            iconPath: 'assets/images/credit-card.svg',
            title: 'Subscription',
            subtitle: 'Manage your subscription',
            onTap: () {/* TODO */},
          ),

          const _SettingsSectionHeader(title: 'Preferences'),
          _SettingsTile(
            iconPath: 'assets/images/bell.svg',
            title: 'Notifications',
            subtitle: 'Manage your notification settings',
            onTap: () {/* TODO */},
          ),
          _SettingsTile(
            iconPath: 'assets/images/shield.svg',
            title: 'Privacy',
            subtitle: 'Manage your privacy settings',
            onTap: () {/* TODO */},
          ),

          const _SettingsSectionHeader(title: 'Support'),
          _SettingsTile(
            iconPath: 'assets/images/question.svg',
            title: 'Help Center',
            subtitle: 'Contact customer support',
            onTap: () {/* TODO */},
          ),
          _SettingsTile(
            iconPath: 'assets/images/info.svg',
            title: 'About',
            subtitle: 'Learn more about GlowScan',
            onTap: () {/* TODO */},
          ),

          const SizedBox(height: 24),

          // ——— LOGOUT TILE ———
          _SettingsTile(
            iconPath:
                'assets/images/arrow-left.svg', // add a logout.svg asset (or swap in another)
            title: 'Logout',
            subtitle: 'Sign out of your account',
            onTap: () => _showLogoutConfirm(context, ref),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  void _showLogoutConfirm(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const Text(
                'Confirm Logout',
                style: AppTheme.heading2,
              ),
              const SizedBox(height: 8),
              const Text(
                'Are you sure you want to log out?',
                style: AppTheme.bodyText,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEEBECE),
                      ),
                      onPressed: () {
                        ref.read(authProvider.notifier).signOut();
                        // Close bottom sheet and pop back to root
                        Navigator.of(context)
                            .popUntil((route) => route.isFirst);
                      },
                      child: const Text(
                        'Logout',
                        style: AppTheme.bodyText,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}

class _SettingsSectionHeader extends StatelessWidget {
  final String title;
  const _SettingsSectionHeader({Key? key, required this.title})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: AppTheme.bodyText.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final String? iconPath;
  final String? imageUrl;
  final bool isProfile;

  const _SettingsTile({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.iconPath,
    this.imageUrl,
    this.isProfile = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: isProfile
          ? CircleAvatar(radius: 28, backgroundImage: NetworkImage(imageUrl!))
          : Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                  child: SvgPicture.asset(iconPath!, width: 24, height: 24)),
            ),
      title: Text(title,
          style: AppTheme.bodyText.copyWith(fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle, style: AppTheme.subtitle.copyWith(fontSize: 14)),
      onTap: onTap,
    );
  }
}
