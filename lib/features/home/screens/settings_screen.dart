import 'package:cally_app/core/theme/app_colors.dart';
import 'package:cally_app/core/theme/app_fonts.dart';
import 'package:flutter/material.dart';


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        backgroundColor: AppColors.darkBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Setting',
          style: AppFonts.titleMedium.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    const SizedBox(height: 8),
                    _buildSettingItem(
                      icon: Icons.play_circle_outline,
                      title: 'Getting Started',
                      onTap: () {},
                    ),
                    _buildSettingItem(
                      icon: Icons.sync,
                      title: 'Sync Data',
                      onTap: () {},
                    ),
                    _buildSettingItem(
                      icon: Icons.security_outlined,
                      title: 'Gamification',
                      onTap: () {},
                    ),
                    _buildSettingItem(
                      icon: Icons.send_outlined,
                      title: 'Send Logs',
                      onTap: () {},
                    ),
                    _buildSettingItem(
                      icon: Icons.settings_outlined,
                      title: 'Settings',
                      onTap: () {},
                    ),
                    _buildSettingItem(
                      icon: Icons.help_outline,
                      title: 'Help?',
                      onTap: () {},
                    ),
                    _buildSettingItem(
                      icon: Icons.cancel_outlined,
                      title: 'Cancel Subscription',
                      onTap: () {},
                    ),
                    const Divider(height: 32),
                    _buildSettingItem(
                      icon: Icons.info_outline,
                      title: 'App Info',
                      onTap: () {},
                    ),
                    _buildSettingItem(
                      icon: Icons.description_outlined,
                      title: 'About Us',
                      onTap: () {},
                    ),
                    _buildSettingItem(
                      icon: Icons.privacy_tip_outlined,
                      title: 'Privacy Policy',
                      onTap: () {},
                    ),
                    _buildSettingItem(
                      icon: Icons.share_outlined,
                      title: 'Share App',
                      onTap: () {},
                    ),
                    const SizedBox(height: 12),
                    _buildSettingItem(
                      icon: Icons.logout,
                      title: 'Logout',
                      iconColor: AppColors.error,
                      textColor: AppColors.error,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: AppColors.primary,
            child: const Icon(
              Icons.person,
              size: 36,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello User!',
                  style: AppFonts.bodySmall.copyWith(
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Welcome to Calley!',
                  style: AppFonts.titleSmall.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    Color? iconColor,
    Color? textColor,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (iconColor ?? AppColors.textPrimary).withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: iconColor ?? AppColors.textPrimary,
          size: 24,
        ),
      ),
      title: Text(
        title,
        style: AppFonts.bodyLarge.copyWith(
          color: textColor ?? AppColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: AppColors.textLight,
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
    );
  }
}
