import 'dart:typed_data';

import 'package:mime/mime.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../constants/app_constant.dart';
import '../constants/app_enum.dart';
import '../constants/app_strings.dart';
import 'api_exception.dart';
import 'data_sync.dart';
import 'models/finance_models.dart';

class ExpensesRepository {
  ExpensesRepository(this._db, this._sync);

  final SupabaseClient _db;
  final DataSync _sync;

  String get _uid => _db.auth.currentUser!.id;

  StorageFileApi get _bucket => _db.storage.from(AppConstants.receiptsBucket);

  Future<List<Expense>> expensesBetween(DateTime from, DateTime to) =>
      guard(() async {
        final rows = await _db
            .from('expenses')
            .select()
            .gte('spent_on', dateOnly(from))
            .lte('spent_on', dateOnly(to))
            .order('spent_on', ascending: false)
            .order('created_at', ascending: false);
        return rows.map(Expense.fromMap).toList();
      });

  Future<List<Expense>> monthExpenses(DateTime month) => expensesBetween(
    DateTime(month.year, month.month),
    DateTime(month.year, month.month + 1, 0),
  );

  Future<List<Expense>> recentExpenses() {
    final now = DateTime.now();
    return expensesBetween(DateTime(now.year, now.month - 5), now);
  }

  Future<void> addExpense({
    required double amount,
    required String? categoryId,
    required DateTime spentOn,
    String? note,
    String? receiptPath,
  }) => guard(() async {
    await _db.from('expenses').insert({
      'amount': amount,
      'category_id': categoryId,
      'spent_on': dateOnly(spentOn),
      'note': _clean(note),
      'receipt_path': receiptPath,
    });
    _sync.notify(DataKind.expenses);
  });

  Future<void> updateExpense(
    String id, {
    required double amount,
    required String? categoryId,
    required DateTime spentOn,
    required String? note,
    required String? receiptPath,
  }) => guard(() async {
    await _db
        .from('expenses')
        .update({
          'amount': amount,
          'category_id': categoryId,
          'spent_on': dateOnly(spentOn),
          'note': _clean(note),
          'receipt_path': receiptPath,
        })
        .eq('id', id);
    _sync.notify(DataKind.expenses);
  });

  Future<void> deleteExpense(Expense e) => guard(() async {
    await _db.from('expenses').delete().eq('id', e.id);
    if (e.receiptPath != null) await _bucket.remove([e.receiptPath!]);
    _sync.notify(DataKind.expenses);
  });

  Future<String> uploadReceipt(Uint8List bytes, String fileName) => guard(
    () async {
      if (bytes.length > AppConstants.maxReceiptBytes) {
        throw const ApiException(AppStrings.errFileTooLarge);
      }

      final mime =
          lookupMimeType(fileName, headerBytes: bytes.take(32).toList()) ?? '';
      if (!AppConstants.allowedReceiptMime.contains(mime)) {
        throw const ApiException(AppStrings.errFileType);
      }
      final ext = extensionFromMime(mime) ?? 'bin';
      final path = '$_uid/${const Uuid().v4()}.$ext';
      await _bucket.uploadBinary(
        path,
        bytes,
        fileOptions: FileOptions(contentType: mime, upsert: false),
      );
      return path;
    },
  );

  Future<void> deleteReceipt(String path) async {
    try {
      await _bucket.remove([path]);
    } catch (_) {}
  }

  Future<String> receiptUrl(String path) =>
      guard(() => _bucket.createSignedUrl(path, 60));

  Future<Uint8List> receiptBytes(String path) =>
      guard(() => _bucket.download(path));

  String? _clean(String? note) =>
      (note?.trim().isEmpty ?? true) ? null : note!.trim();
}
