import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../khazna_app.dart';
import '../constants/app_colors.dart';
import 'translation.dart';

final amountFormatter = FilteringTextInputFormatter.allow(
  RegExp(r'^\d{0,9}(\.\d{0,2})?'),
);

String editableAmount(double v) =>
    v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

class AppToast {
  AppToast(String message, {bool isError = false}) {
    final messenger = KhaznaApp.messengerKey.currentState;
    if (messenger == null || message.isEmpty) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message.trans),
          backgroundColor: isError ? AppColors.danger : null,
        ),
      );
  }
}
