import 'package:file_picker/file_picker.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../common/app_lock/controller/app_lock_bloc.dart';
import '../../controller/expense_form_bloc.dart';

void showReceiptSourceSheet(BuildContext context, ExpenseFormBloc bloc) {
  Future<void> pickImage(ImageSource source) async {
    final file = await AppLockBloc.whileSuspended(
      () => ImagePicker().pickImage(
        source: source,
        imageQuality: 75,
        maxWidth: 2000,
      ),
    );
    if (file == null) return;
    bloc.add(ExpenseFormReceiptPicked(await file.readAsBytes(), file.name));
  }

  Future<void> pickPdf() async {
    final file = await AppLockBloc.whileSuspended(
      () => FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['pdf'],
      ),
    );
    if (file == null) return;
    bloc.add(ExpenseFormReceiptPicked(await file.readAsBytes(), file.name));
  }

  showModalBottomSheet<void>(
    context: context,
    builder: (c) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(PhosphorIconsRegular.camera),
            title: Text(AppStrings.takePhoto.trans),
            onTap: () {
              Navigator.pop(c);
              pickImage(ImageSource.camera);
            },
          ),
          ListTile(
            leading: const Icon(PhosphorIconsRegular.images),
            title: Text(AppStrings.fromGallery.trans),
            onTap: () {
              Navigator.pop(c);
              pickImage(ImageSource.gallery);
            },
          ),
          ListTile(
            leading: const Icon(PhosphorIconsRegular.filePdf),
            title: Text(AppStrings.pdfFile.trans),
            onTap: () {
              Navigator.pop(c);
              pickPdf();
            },
          ),
        ],
      ),
    ),
  );
}
