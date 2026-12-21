import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../funcations/translation.dart';

Future<bool> confirmDelete(
  BuildContext context, {
  required String title,
  required String message,
}) async {
  final ok = await showDialog<bool>(
    context: context,
    useRootNavigator: false,
    builder: (c) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: Text(AppStrings.cancel.trans),
        ),
        TextButton(
          onPressed: () => Navigator.pop(c, true),
          child: Text(
            AppStrings.delete.trans,
            style: const TextStyle(color: AppColors.danger),
          ),
        ),
      ],
    ),
  );
  return ok == true;
}
