import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

Future<void> initLocalization() async {
  await EasyLocalization.ensureInitialized();
}

EasyLocalization localization(Widget app) => EasyLocalization(
  supportedLocales: const [Locale('ar'), Locale('en')],
  path: 'assets/languages',
  fallbackLocale: const Locale('ar'),
  saveLocale: true,
  startLocale: const Locale('ar'),
  child: app,
);

List<LocalizationsDelegate<dynamic>> localizationDelegates(
  BuildContext context,
) => context.localizationDelegates;

List<Locale> supportedLocales(BuildContext context) => context.supportedLocales;

Locale locale(BuildContext context) => context.locale;

bool isArabic(BuildContext context) => context.locale.languageCode == 'ar';

Future<void> changeLanguage(BuildContext context, String lang) async {
  await context.setLocale(Locale(lang));

  WidgetsBinding.instance.addPostFrameCallback((_) {
    void rebuild(Element element) {
      element.markNeedsBuild();
      element.visitChildren(rebuild);
    }

    WidgetsBinding.instance.rootElement?.visitChildren(rebuild);
  });
}

extension Translation on String {
  String get trans => this.tr();

  String transNamed(Map<String, String> args) => tr(this, namedArgs: args);
}
