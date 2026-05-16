import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_card.dart';
import 'package:zyro/src/features/dashboard/ui/widgets/app_bottom_navigation.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.screenPadding),
        children: [
          AppCard(
            child: Row(
              children: [
                ClipOval(
                  child: CachedNetworkImage(
                    imageUrl:
                        'https://images.unsplash.com/photo-1494790108377-be9c29b29330',
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const CircleAvatar(
                      radius: 28,
                      backgroundColor: AppColors.secondary,
                      child:
                          Text('MN', style: TextStyle(color: AppColors.white)),
                    ),
                    errorWidget: (context, url, error) => const CircleAvatar(
                      radius: 28,
                      backgroundColor: AppColors.secondary,
                      child:
                          Text('MN', style: TextStyle(color: AppColors.white)),
                    ),
                  ),
                ),
                const SizedBox(width: AppSizes.md),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Meshack N.',
                          style: TextStyle(fontWeight: FontWeight.w900)),
                      Text('Verified Zyro customer'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.xl),
          const _SettingsTile(
              icon: Icons.security_rounded, title: 'Security and PIN'),
          const _SettingsTile(
              icon: Icons.notifications_rounded, title: 'Notifications'),
          const _SettingsTile(
              icon: Icons.account_balance_rounded, title: 'Linked banks'),
          const _SettingsTile(
              icon: Icons.help_outline_rounded, title: 'Help center'),
        ],
      ),
      bottomNavigationBar: const AppBottomNavigation(currentIndex: 4),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppColors.softSurface,
        child: Icon(icon, color: AppColors.primary),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      trailing: const Icon(Icons.chevron_right_rounded),
    );
  }
}
