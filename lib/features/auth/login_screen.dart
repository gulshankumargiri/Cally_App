import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../../core/routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/input_field.dart';
import '../home/screens/initial_page.dart';
import 'auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = context.read<AuthProvider>();
    try {
     final result = await authProvider.login(
      _emailController.text.trim(),
      _passwordController.text,
    );

    if (!mounted) return;

    if (result['success'] == true && authProvider.userId != null) {
      Navigator.push(context, MaterialPageRoute(builder: (context)=>InitialPage(userId: authProvider.userId.toString())));


    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result['message'] ?? 'Login failed'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('An error occurred: $e'),
        backgroundColor: AppColors.error,
      ),
    );
  }
}
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(7),
            height: MediaQuery.of(context).size.height,
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Image.asset(
                  'assets/images/img.png',
                  height:80,
                  errorBuilder: (_, __, ___) => Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: AppColors.textWhite,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.phone_in_talk,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ),
                SingleChildScrollView(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Container(
                    height: MediaQuery.of(context).size.height/1.3,
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(topRight: Radius.circular(20),topLeft: Radius.circular(20)),
                      border: BoxBorder.fromLTRB(
                        top: BorderSide(
                          color: AppColors.border,
                          width: 2.0,
                        ),
                        left: BorderSide(
                          color: AppColors.border,
                          width: 2.0,
                        ),
                        right: BorderSide(
                          color: AppColors.border,
                          width: 2.0,
                        ),
          
                      )
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                children: [
                                  Text(
                                  'Welcome!',
                                  style: AppFonts.displayMedium.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Please login to continue',
                                    style: AppFonts.bodyMedium.copyWith(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 32),
                                  InputField(
                                    hint: 'Email',
                                    controller: _emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    suffixIcon: FontAwesomeIcons.envelope,
                                    validator: (val) {
                                      if (val == null || val.isEmpty) {
                                        return 'Email is required';
                                      }
                                      if (!val.contains('@')) return 'Enter a valid email';
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 20),
                                  InputField(
                                    hint: 'Password',
                                    controller: _passwordController,
                                    obscureText: true,
                                    suffixIcon: FontAwesomeIcons.lock,
                                    validator: (val) {
                                      if (val == null || val.isEmpty) {
                                        return 'Password is required';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 12),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton(
                                      onPressed: () {
                                        Navigator.pushNamed(context, Routes.sendOtp);
                                      },
                                      child: Text(
                                        'Forgot Password?',
                                        style: AppFonts.bodyMedium.copyWith(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  const SizedBox(height: 24),
                                  Center(
                                    child: TextButton(
                                      onPressed: () {
                                        Navigator.pushNamed(context, Routes.register);
                                      },
                                      child: Text.rich(
                                        TextSpan(
                                          text: "Don't have an account? ",
                                          style: AppFonts.bodyMedium,
                                          children: [
                                            TextSpan(
                                              text: 'Sign Up',
                                              style: AppFonts.bodyMedium.copyWith(
                                                color: AppColors.primary,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Consumer<AuthProvider>(
                                    builder: (context, auth, _) {
                                      return PrimaryButton(
                                        text: 'Sign In',
                                        onPressed: _handleLogin,
                                        isLoading: auth.loading,
                                      );
                                    },
                                  ),
          
                                ],
                              ),
          
                            ],
                          ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
