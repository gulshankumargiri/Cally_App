import 'package:flutter/material.dart';
import '../../core/routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_fonts.dart';
import '../../widgets/primary_button.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String? selectedLanguage='en';

  final List<Map<String, String>> languages = [
    {'english': 'English', 'native': 'Hi', 'code': 'en'},
    {'english': 'Hindi', 'native': 'नमस्ते', 'code': 'hi'},
    {'english': 'Bengali', 'native': 'নমস্কার', 'code': 'bn'},
    {'english': 'Telugu', 'native': 'నమస్కారం', 'code': 'te'},
    {'english': 'Marathi', 'native': 'नमस्कार', 'code': 'mr'},
    {'english': 'Tamil', 'native': 'வணக்கம்', 'code': 'ta'},
    {'english': 'Urdu', 'native': 'السلام علیکم', 'code': 'ur'},
    {'english': 'Gujarati', 'native': 'કેમ છો', 'code': 'gu'},
    {'english': 'Kannada', 'native': 'ನಮಸ್ಕಾರ', 'code': 'kn'},
    {'english': 'Odia', 'native': 'ନମସ୍କାର', 'code': 'or'},
    {'english': 'Malayalam', 'native': 'നമസ്കാരം', 'code': 'ml'},
    {'english': 'Punjabi', 'native': 'ਸਤ ਸ੍ਰੀ ਅਕਾਲ', 'code': 'pa'},
    {'english': 'French', 'native': 'Bonjour', 'code': 'fr'},
    {'english': 'Spanish', 'native': 'Hola', 'code': 'es'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Text(
                'Choose Your Language',
                style: AppFonts.titleLarge.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 32),
              Container(
                height: MediaQuery.of(context).size.height / 1.5,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(20)),
                  border: Border.all(
                    color: AppColors.border,
                    width: 2.0,
                  ),
                ),
                child: ListView.separated(
                  itemCount: languages.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final lang = languages[index];
                    final isSelected = selectedLanguage == lang['code'];

                    return InkWell(
                      onTap: () {
                        setState(() {
                          selectedLanguage = lang['code'];
                        });
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primary
                                : Colors.transparent,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                // ✅ Safe string formatting
                                "${lang['english'] ?? ''}\n${lang['native'] ?? ''}",


                                style: AppFonts.bodyLarge.copyWith(
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  color: isSelected
                                      ? AppColors.primary
                                      : AppColors.textPrimary,
                                ),
                              ),
                            ),
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.primary
                                      : AppColors.border,
                                  width: 2,
                                ),
                                color: isSelected
                                    ? AppColors.primary
                                    : Colors.transparent,
                              ),
                              child: isSelected
                                  ? const Icon(
                                Icons.check,
                                size: 16,
                                color: Colors.white,
                              )
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                text: 'Select',
                onPressed: selectedLanguage != null
                    ? () {
                  Navigator.pushNamed(context, Routes.register);
                }
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
