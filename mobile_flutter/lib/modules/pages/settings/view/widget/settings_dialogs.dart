import 'package:flutter/material.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/common_fun.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/funcations/validate.dart';

/// Dialogs only collect input; the caller sends the result to the bloc.
/// All stay under the app lock overlay (useRootNavigator: false).

Future<String?> showNameDialog(BuildContext context, String initial) async {
  final c = TextEditingController(text: initial);
  final ok = await showDialog<bool>(
    context: context,
    useRootNavigator: false,
    builder: (d) => AlertDialog(
      title: Text(AppStrings.fullName.trans),
      content: TextField(
        controller: c,
        autofocus: true,
        maxLength: 80,
        textCapitalization: TextCapitalization.words,
      ),
      actions: _actions(d),
    ),
  );
  return ok == true ? c.text.trim() : null;
}

Future<double?> showSalaryDialog(BuildContext context, double? initial) async {
  final c = TextEditingController(
    text: initial == null ? '' : editableAmount(initial),
  );
  final ok = await showDialog<bool>(
    context: context,
    useRootNavigator: false,
    builder: (d) => AlertDialog(
      title: Text(AppStrings.monthlySalary.trans),
      content: TextField(
        controller: c,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [amountFormatter],
      ),
      actions: _actions(d),
    ),
  );
  return ok == true ? double.tryParse(c.text) : null;
}

/// Returns the new password once both fields are valid and match.
Future<String?> showChangePasswordDialog(BuildContext context) async {
  final form = GlobalKey<FormState>();
  final pass = TextEditingController();
  final confirm = TextEditingController();
  final ok = await showDialog<bool>(
    context: context,
    useRootNavigator: false,
    builder: (d) => AlertDialog(
      title: Text(AppStrings.changePassword.trans),
      content: Form(
        key: form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: pass,
              obscureText: true,
              autofocus: true,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(
                labelText: AppStrings.newPassword.trans,
              ),
              validator: Validate.newPassword,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: confirm,
              obscureText: true,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(
                labelText: AppStrings.confirmPassword.trans,
              ),
              validator: (v) => Validate.confirmPassword(v, pass.text),
            ),
          ],
        ),
      ),
      actions: _actions(
        d,
        onSave: () {
          if (form.currentState!.validate()) Navigator.pop(d, true);
        },
      ),
    ),
  );
  return ok == true ? pass.text : null;
}

/// The user has to type the confirmation word before the button enables.
Future<bool> showDeleteAccountDialog(BuildContext context) async {
  final typed = TextEditingController();
  final word = AppStrings.deleteConfirmWord.trans;
  final ok = await showDialog<bool>(
    context: context,
    useRootNavigator: false,
    builder: (d) => StatefulBuilder(
      builder: (d, setDialog) {
        final matches = typed.text.trim() == word;
        return AlertDialog(
          title: Text(AppStrings.deleteAccountTitle.trans),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppStrings.deleteAccountMessage.trans),
              const SizedBox(height: 12),
              Text(AppStrings.typeToConfirm.transNamed({'word': word})),
              const SizedBox(height: 8),
              TextField(controller: typed, onChanged: (_) => setDialog(() {})),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(d, false),
              child: Text(AppStrings.cancel.trans),
            ),
            TextButton(
              onPressed: matches ? () => Navigator.pop(d, true) : null,
              child: Text(
                AppStrings.deleteAccount.trans,
                style: TextStyle(color: matches ? AppColors.danger : null),
              ),
            ),
          ],
        );
      },
    ),
  );
  return ok == true;
}

List<Widget> _actions(BuildContext d, {VoidCallback? onSave}) => [
  TextButton(
    onPressed: () => Navigator.pop(d, false),
    child: Text(AppStrings.cancel.trans),
  ),
  TextButton(
    onPressed: onSave ?? () => Navigator.pop(d, true),
    child: Text(AppStrings.save.trans),
  ),
];
