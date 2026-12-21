import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../funcations/translation.dart';

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    final arabic = isArabic(context);
    return TextButton.icon(
      onPressed: () => changeLanguage(context, arabic ? 'en' : 'ar'),
      icon: const Icon(PhosphorIconsRegular.translate),
      label: Text(arabic ? 'English' : 'العربية'),
    );
  }
}
