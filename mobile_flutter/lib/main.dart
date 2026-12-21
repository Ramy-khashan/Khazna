import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:khazna/core/funcations/responsive.dart';
import 'core/constants/secrets.dart';
import 'core/funcations/service_locator.dart';
import 'core/funcations/translation.dart';
import 'khazna_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    Secrets.assertConfigured();
  } on StateError catch (e) {
    runApp(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(e.message, textAlign: TextAlign.center),
            ),
          ),
        ),
      ),
    );
    return;
  }
  // await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Future.wait([
    initLocalization(),
    initService(),
    initializeDateFormatting('ar'),
    initializeDateFormatting('en'),
    initScreenUtils(),
  ]);
  runApp(localization(const KhaznaApp()));
}
