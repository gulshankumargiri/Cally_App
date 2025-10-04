import 'package:cally_app/features/auth/language_screen.dart';
import 'package:cally_app/features/auth/login_screen.dart';
import 'package:cally_app/features/auth/register_screen.dart';
import 'package:cally_app/features/auth/send_otp_screen.dart';
import 'package:cally_app/features/auth/verify_otp_screen.dart';
import 'package:cally_app/features/home/dashboard_screen.dart';
import 'package:cally_app/features/home/detail_screen.dart';
import 'package:cally_app/features/home/profile_screen.dart';
import 'package:cally_app/features/home/settings_screen.dart';
import 'package:cally_app/features/home/graph_screen.dart';
import 'package:flutter/material.dart';

import '../widgets/otp_field.dart';

class Routes {
  static const language = '/language';
  static const register = '/register';
  static const login = '/login';
  static const sendOtp = '/send-otp';
  static const verifyOtp = '/verify-otp';
  static const dashboard = '/dashboard';
  static const detail = '/detail';
  static const profile = '/profile';
  static const settings = '/settings';
  static const graph = '/graph';
}

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.language:
        return MaterialPageRoute(builder: (_) => const LanguageScreen());
      case Routes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case Routes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case Routes.sendOtp:
        return MaterialPageRoute(builder: (_) => const SendOtpScreen());
      case Routes.verifyOtp:
        final String phone = settings.arguments as String;
        return MaterialPageRoute(builder: (_) =>  VerifyOtpScreen(phoneNumber:phone ));
      case Routes.dashboard:
      // 👇 yahan tumhe userId API se milega toh usko settings.arguments ke through pass karo
        final userId = settings.arguments as String;
        return MaterialPageRoute(
            builder: (_) => DashboardScreen(userId: userId));
      case Routes.detail:
        final id = settings.arguments as String;
        return MaterialPageRoute(builder: (_) => DetailScreen(id: id));
      case Routes.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case Routes.settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      case Routes.graph:
        return MaterialPageRoute(builder: (_) => const GraphScreen());
      default:
        return MaterialPageRoute(builder: (_) => const LanguageScreen());
    }
  }
}
