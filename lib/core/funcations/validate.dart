import '../constants/app_strings.dart';
import 'translation.dart';

class Validate {
  static RegExp letter = RegExp(r'[A-Za-z]');
  static RegExp digit = RegExp(r'\d');

  static String? email(String? value) =>
      (value ?? '').contains('@') ? null : AppStrings.invalidEmail.trans;

  static String? fullName(String? value) =>
      (value ?? '').trim().length < 2 ? AppStrings.enterFullName.trans : null;

  static String? password(String? value) =>
      (value ?? '').isEmpty ? AppStrings.enterPassword.trans : null;

  static String? newPassword(String? value) {
    final p = value ?? '';
    if (p.isEmpty) return AppStrings.enterPassword.trans;
    if (p.length < 10) return AppStrings.passwordTooShort.trans;
    if (!letter.hasMatch(p) || !digit.hasMatch(p)) {
      return AppStrings.passwordNeedsLettersDigits.trans;
    }
    return null;
  }

  static String? confirmPassword(String? value, String password) =>
      value != password ? AppStrings.passwordsDontMatch.trans : null;
}
