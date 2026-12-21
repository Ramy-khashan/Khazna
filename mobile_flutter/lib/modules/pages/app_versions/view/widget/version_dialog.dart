import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/constants/secrets.dart';
import '../../../../../core/funcations/translation.dart';
import '../../controller/app_versions_bloc.dart';

Future<void> showVersionDialog(BuildContext context) async {
  final bloc = context.read<AppVersionsBloc>();
  int nextFor(String platform) {
    final list = bloc.state.of(platform);
    return list.isEmpty ? 1 : list.first.version + 1;
  }

  var platform = Secrets.platform;
  final number = TextEditingController(text: '${nextFor(platform)}');
  final note = TextEditingController();
  final ok = await showDialog<bool>(
    context: context,
    useRootNavigator: false,
    builder: (d) => StatefulBuilder(
      builder: (d, set) => AlertDialog(
        title: Text(AppStrings.newVersion.trans),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'android',
                    label: Text('Android'),
                    icon: Icon(PhosphorIconsRegular.androidLogo),
                  ),
                  ButtonSegment(
                    value: 'ios',
                    label: Text('iOS'),
                    icon: Icon(PhosphorIconsRegular.appleLogo),
                  ),
                ],
                selected: {platform},
                onSelectionChanged: (s) => set(() {
                  platform = s.first;
                  number.text = '${nextFor(platform)}';
                }),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: number,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: AppStrings.versionNumber.trans,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: note,
                maxLength: 80,
                decoration: InputDecoration(
                  labelText: AppStrings.noteOptional.trans,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: Text(AppStrings.cancel.trans),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(d, true),
            child: Text(AppStrings.add.trans),
          ),
        ],
      ),
    ),
  );
  final version = int.tryParse(number.text) ?? 0;
  if (ok == true && version > 0) {
    final text = note.text.trim();
    bloc.add(
      AppVersionAdded(
        platform: platform,
        version: version,
        note: text.isEmpty ? null : text,
      ),
    );
  }
  number.dispose();
  note.dispose();
}
