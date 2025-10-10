import 'package:flutter/material.dart';
import '../../../core/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_fonts.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(

        color: AppColors.border,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  _buildMenuItem(
                    context,
                    icon: Icons.rocket_launch_outlined,
                    title: 'Getting Started',
                    onTap: () {},
                  ),
                  _buildMenuItem(
                    context,
                    icon: Icons.cloud_sync_outlined,
                    title: 'Sync Data',
                    onTap: () {},
                  ),
                  _buildMenuItem(
                    context,
                    icon: Icons.dashboard_outlined,
                    title: 'Gamification',
                    onTap: () {},
                  ),
                  _buildMenuItem(
                    context,
                    icon: Icons.perm_phone_msg,
                    title: 'Send Logs',
                    onTap: () {},
                  ),
                  _buildMenuItem(
                    context,
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, Routes.settings);
                    },
                  ),
                  _buildMenuItem(
                    context,
                    icon: Icons.support_agent_outlined,
                    title: 'Help?',
                    onTap: () {},
                  ),
                  _buildMenuItem(
                    context,
                    icon: Icons.manage_accounts_outlined,
                    title: 'Cancel Subscription',
                    onTap: () {},
                  ),
                  const Divider(color: Colors.grey, height: 24),
                  _buildFooter(),
                  _buildMenuItem(
                    context,
                    icon: Icons.description_outlined,
                    title: 'About Us',
                    onTap: () {},
                  ),
                  _buildMenuItem(
                    context,
                    icon: Icons.privacy_tip_outlined,
                    title: 'Privacy Policy',
                    onTap: () {},
                  ),
                  _buildMenuItem(
                    context,
                    icon: Icons.verified_user_outlined,
                    title: 'Version 1.01.52',
                    onTap: () {},
                  ),
                  _buildMenuItem(
                    context,
                    icon: Icons.share_outlined,
                    title: 'Share App',
                    onTap: () {},
                  ),
                  _buildMenuItem(
                    context,
                    icon: Icons.logout,
                    title: 'Logout',
                    onTap: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        Routes.login,
                            (route) => false,
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: AppColors.primary,
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: AppColors.primary,
                child: Image.asset(
                  'assets/images/user.png',
                  height: 100,


                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: 10,
                      children: [
                        Text(
                          'Swati!',
                          style: AppFonts.titleMedium.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                        Text("• Personal",style: AppFonts.bodyMedium.copyWith(
                          color: AppColors.warning,
                        ),)
                      ],
                    ),
                    
                    const SizedBox(height: 4),
                    Text(
                      'user@gmail.com',
                      style: AppFonts.bodyMedium.copyWith(
                        color:AppColors.border,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
      BuildContext context, {
        required IconData icon,
        required String title,
        Widget? trailing,
        Color? textColor,
        VoidCallback? onTap,
      }) {
    return ListTile(
      leading: Container(
        alignment: Alignment.center,
        width: 60,
        height: 40,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(
              Radius.circular(20)),

        ),
        child: Icon(
          icon,
          color: textColor ?? Colors.black,

          size: 24,
        ),
      ),
      title: Text(
        title,
        style: AppFonts.bodyMedium.copyWith(
          color: textColor ?? Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: trailing,
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Text(
        'App Info',
        style: AppFonts.bodySmall.copyWith(
          color: AppColors.primary,
          fontSize: 21,
          fontWeight: FontWeight.bold
        ),
        textAlign: TextAlign.start,
      ),
    );
  }
}
