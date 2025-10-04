import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../../core/routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/input_field.dart';
import 'auth_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _whatsapp = TextEditingController();
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _whatsapp.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please agree to Terms and Conditions'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final authProvider = context.read<AuthProvider>();
    try {
      final result = await authProvider.register(
        _nameController.text.trim(),
        _emailController.text.trim(),
        _passwordController.text,
        _whatsapp.text.trim(),
        _phoneController.text.trim(),
      );
      print("Register response: $result");

      if (!mounted) return;

      if (result['success'] == true) {
        // Pehle success message show karo
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message'] ?? 'Registered successfully'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pushNamed(
          context,
          Routes.verifyOtp,
          arguments: _whatsapp.text.trim(),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message'] ?? 'Registration failed'),
            backgroundColor: Colors.red,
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
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                Image.asset(
                  'assets/images/img.png',
                  height: 80,
                  errorBuilder: (_, __, ___) => Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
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
                    height: MediaQuery.of(context).size.height / 1.3,
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(20),
                        topLeft: Radius.circular(20),
                      ),
                      border: BoxBorder.fromLTRB(
                        top: BorderSide(color: AppColors.border, width: 2.0),
                        left: BorderSide(color: AppColors.border, width: 2.0),
                        right: BorderSide(color: AppColors.border, width: 2.0),
                      ),
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text(
                                'Welcome!',
                                style: AppFonts.displayLarge.copyWith(
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Please register to continue',
                                style: AppFonts.bodyMedium.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 32),
                              InputField(
                                hint: 'Name',
                                controller: _nameController,
                                suffixIcon: FontAwesomeIcons.userTie,
                                validator: (val) {
                                  if (val == null || val.isEmpty)
                                    return 'Name is required';
                                  return null;
                                },
                              ),
                              const SizedBox(height: 20),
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
                                validator: (val) {
                                  if (val == null || val.isEmpty) {
                                    return 'Password is required';
                                  }
                                  if (val.length < 6) {
                                    return 'Password must be at least 6 characters';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 20),
                              InputField(
                                controller: _whatsapp,
          
                                keyboardType: TextInputType.phone,
                                suffixIcon: FontAwesomeIcons.whatsapp,
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.all(1.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('🇮🇳', style: AppFonts.bodyLarge),
                                      const SizedBox(width: 2),
                                      Text(
                                        '+91 ',
                                        style: AppFonts.bodyLarge.copyWith(
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                validator: (val) {
                                  if (val == null || val.isEmpty) {
                                    return 'Whatsapp number is required';
                                  }
                                  if (val.length < 10) {
                                    return 'Enter a valid Whatsapp number';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 20),
                              InputField(
                                hint: 'Mobile number',
                                controller: _phoneController,
                                keyboardType: TextInputType.phone,
                                suffixIcon: FontAwesomeIcons.mobileScreen,
                                validator: (val) {
                                  if (val == null || val.isEmpty) {
                                    return 'Mobile number is required';
                                  }
                                  if (val.length < 10) {
                                    return 'Enter a valid mobile number';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  SizedBox(
                                    height: 24,
                                    width: 24,
                                    child: Checkbox(
                                      value: _agreedToTerms,
                                      onChanged: (val) {
                                        setState(() {
                                          _agreedToTerms = val ?? false;
                                        });
                                      },
                                      activeColor: AppColors.primary,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text.rich(
                                      TextSpan(
                                        text: 'I agree to the ',
                                        style: AppFonts.bodySmall,
                                        children: [
                                          TextSpan(
                                            text: 'Terms and Conditions',
                                            style: AppFonts.bodySmall.copyWith(
                                              color: AppColors.primary,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Center(
                                child: TextButton(
                                  onPressed: () {
                                    Navigator.pushNamed(context, Routes.login);
                                  },
                                  child: Text.rich(
                                    TextSpan(
                                      text: 'Already have an account? ',
                                      style: AppFonts.bodyMedium,
                                      children: [
                                        TextSpan(
                                          text: 'Sign In',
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
                                    text: 'Sign Up',
                                    onPressed: _handleRegister,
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
