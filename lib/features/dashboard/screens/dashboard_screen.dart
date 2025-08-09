import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glowscan_app/core/models/user.dart';
import 'package:glowscan_app/core/providers/user_data_provider.dart';
import 'package:glowscan_app/core/theme/app_theme.dart';
import 'package:glowscan_app/features/common/widgets/main_navigation.dart';

// The screen is now a ConsumerWidget to access Riverpod providers
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the userProvider to get the current user's data.
    // The UI will automatically update when this data changes.
    final user = ref.watch(userProvider);

    // Placeholder data for parts of the UI that are not yet connected to the backend
    const skinScoreImageUrl =
        "https://lh3.googleusercontent.com/aida-public/AB6AXuBV3LpP0qL2a1dBsmYQKCOT7j3aXP0NgStsylsT0NOo9RO49gImfU4C9W5MAJ5k082BbtF2ctRjsXGUUjGEoLjhp9NkOViImRnMyy03PVqq9082Xb6uLmjxvQI2kiiSzEP1qeD4HACaxNh8IjgklXtP8_Ah9Bsap0rPAEqPfFjf93rbqSXIujj4qwabQUitGBPqSflsePRSgcP7dGn8_hviTHHOwK_YRoFG69VS7_ueGGI8JV40Dm9IsOkuNhBuH05nT_FjTwO2ipZD";
    const skinScore = "85/100";

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAppBar(context, ref, user),
              _buildProfileHeader(user),
              _buildAiScoreCard(skinScoreImageUrl, skinScore),
              _buildScanButton(context, ref),
              _buildSectionHeader("Last Scan Summary"),
              _buildScanSummaryGrid(),
              _buildSectionHeader("Quick Links"),
              _buildQuickLinks(ref),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, WidgetRef ref, User? user) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            radius: 20,
            // Use the user's profile image with a fallback
            backgroundImage: NetworkImage(
                user?.profileImageUrl ?? 'https://placehold.co/128'),
          ),
          IconButton(
            icon: SvgPicture.asset(
              'assets/images/gear.svg',
              colorFilter:
                  const ColorFilter.mode(AppTheme.textPrimary, BlendMode.srcIn),
            ),
            onPressed: () {
              // Navigate by updating the provider's state
              ref.read(mainScreenIndexProvider.notifier).state =
                  4; // 4 is the index for Settings
            },
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(User? user) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(
                user?.profileImageUrl ?? 'https://placehold.co/128'),
          ),
          const SizedBox(width: 16),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Use the user's actual first name with a fallback
              Text(user?.firstName ?? 'Welcome', style: AppTheme.heading2),
              const Text('Welcome back', style: AppTheme.subtitle),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAiScoreCard(String imageUrl, String score) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Card(
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Column(
          children: [
            Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(8)),
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AI Skin Score',
                    style: AppTheme.bodyText
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  Text(score, style: AppTheme.subtitle),
                  const SizedBox(height: 4),
                  const Text(
                    "Your skin score is calculated based on your latest scan results and provides insights into your skin's overall health.",
                    style: AppTheme.subtitle,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScanButton(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: () {
            // The scan button should open the scan screen modally
            ref.read(mainScreenIndexProvider.notifier).state = 1;
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primary,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: Text(
            'Scan My Skin',
            style: AppTheme.bodyText
                .copyWith(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Text(title, style: AppTheme.heading2),
    );
  }

  Widget _buildScanSummaryGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        childAspectRatio: 2.5, // Adjusted for better spacing
        children: const [
          _ScanMetric(metric: 'Hydration', value: '8/10'),
          _ScanMetric(metric: 'Texture', value: '7/10'),
          _ScanMetric(metric: 'Redness', value: '6/10'),
          _ScanMetric(metric: 'Pores', value: '7/10'),
          _ScanMetric(metric: 'Wrinkles', value: '5/10'),
          _ScanMetric(metric: 'Acne', value: '9/10'),
        ],
      ),
    );
  }

  Widget _buildQuickLinks(WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          _QuickLinkCard(
            title: 'Daily Routine',
            iconPath: 'assets/images/sun.svg',
            onTap: () => ref.read(mainScreenIndexProvider.notifier).state =
                2, // Index for Routine
          ),
          const SizedBox(height: 12),
          _QuickLinkCard(
            title: 'Progress Tracker',
            iconPath: 'assets/images/chart-line.svg',
            onTap: () => ref.read(mainScreenIndexProvider.notifier).state =
                3, // Index for Progress
          ),
          const SizedBox(height: 12),
          _QuickLinkCard(
            title: 'Skincare Tips',
            iconPath: 'assets/images/lightbulb.svg',
            onTap: () {/* TODO: Navigate to Skincare Tips screen */},
          ),
        ],
      ),
    );
  }
}

class _ScanMetric extends StatelessWidget {
  final String metric;
  final String value;

  const _ScanMetric({required this.metric, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppTheme.border)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Prevents overflow
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(metric, style: AppTheme.subtitle.copyWith(fontSize: 14)),
          Text(value, style: AppTheme.bodyText.copyWith(fontSize: 14)),
        ],
      ),
    );
  }
}

class _QuickLinkCard extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback onTap;

  const _QuickLinkCard({
    required this.title,
    required this.iconPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppTheme.border),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              iconPath,
              width: 24,
              height: 24,
              colorFilter:
                  const ColorFilter.mode(AppTheme.textPrimary, BlendMode.srcIn),
            ),
            const SizedBox(width: 12),
            Text(title,
                style: AppTheme.bodyText.copyWith(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
