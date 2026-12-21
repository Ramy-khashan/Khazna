import 'package:flutter/material.dart';

import '../funcations/translation.dart';

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    final arabic = isArabic(context);
    return TextButton.icon(
      onPressed: () => changeLanguage(context, arabic ? 'en' : 'ar'),
      icon: const Icon(Icons.language),
      label: Text(arabic ? 'English' : 'العربية'),
    );
  }
}
