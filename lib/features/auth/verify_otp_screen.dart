import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/otp_field.dart';
import 'auth_provider.dart';

class VerifyOtpScreen extends StatefulWidget {
  final String phoneNumber;
  const VerifyOtpScreen({
    super.key,
    required this.phoneNumber,
  });

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  String otp = "";
  final List<TextEditingController> _controllers =
  List.generate(6, (_) => TextEditingController());

  Future<void> _handleVerifyOtp() async {
    if (otp.length == 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('OTP Verified'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.pushNamed(
        context,
        Routes.login,
      );

    }

    // final auth = context.read<AuthProvider>();
    // final result = await authProvider.verifyOtp(widget.phoneNumber, otp);

    if (!mounted) return;

    // if (result['success'] != true && authProvider.userId == null) {
    //   Navigator.pushNamed(
    //     context,
    //     Routes.login,
    //
    //   );
    // } else {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(
    //       content: Text(result['message'] ?? 'OTP verification failed'),
    //       backgroundColor: AppColors.error,
    //     ),
    //   );
    // }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Center(
              child: Image.asset(
                'assets/images/img.png',
                height: 60,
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
            ),
              Container(
                height: MediaQuery.of(context).size.height / 1.2,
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
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        const SizedBox(height: 32),
                        Text(
                          'Whatsapp OTP Verification',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 30,
                            height: 1.2,

                          ),),
                        const SizedBox(height: 12),
                        Text(
                          'Please enter the number of member of registered family, we will sent an OTP to your email.',
                          style: AppFonts.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 40),
                        OTPField(
                          controller: _controllers,
                          onCompleted: (value) {
                            otp = value;
                          },
                        ),
                        Text("+91 ${widget.phoneNumber}"),
                      ],
                    ),
                    // ✅ Fixed OTPField usage

                    Column(
                      children: [
                        Center(
                          child: TextButton(
                            onPressed: () {
                              // Resend OTP logic
                            },
                            child: Text.rich(
                              TextSpan(
                                text: "Didn't receive OTP code? ",
                                style: AppFonts.bodyMedium,
                                children: [
                                  TextSpan(
                                    text: 'Resend OTP',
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
                        PrimaryButton(
                          text: 'Verify',
                          onPressed: _handleVerifyOtp,
                          isLoading: auth.loading,
                        ),
                      ],
                    )




                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
