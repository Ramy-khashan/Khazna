import 'package:supabase_flutter/supabase_flutter.dart';

import '../constants/app_enum.dart';
import 'api_exception.dart';
import 'data_sync.dart';
import 'models/finance_models.dart';

class SavingsRepository {
  SavingsRepository(this._db, this._sync);

  final SupabaseClient _db;
  final DataSync _sync;

  Future<List<SavingsGoal>> goals() => guard(() async {
    final goals = await _db.from('savings_goals').select().order('created_at');
    final entries = await _db.from('savings_entries').select('goal_id, amount');
    final totals = <String, double>{};
    for (final e in entries) {
      final id = e['goal_id'] as String;
      totals[id] = (totals[id] ?? 0) + (e['amount'] as num).toDouble();
    }
    return goals
        .map((g) => SavingsGoal.fromMap(g, saved: totals[g['id']] ?? 0))
        .toList();
  });

  Future<void> addGoal(String name, double? target, DateTime? deadline) =>
      guard(() async {
        await _db.from('savings_goals').insert({
          'name': name.trim(),
          'target_amount': target,
          'deadline': deadline == null ? null : dateOnly(deadline),
        });
        _sync.notify(DataKind.savings);
      });

  Future<void> updateGoal(
    String id, {
    required String name,
    required double? target,
    required DateTime? deadline,
  }) => guard(() async {
    await _db
        .from('savings_goals')
        .update({
          'name': name.trim(),
          'target_amount': target,
          'deadline': deadline == null ? null : dateOnly(deadline),
        })
        .eq('id', id);
    _sync.notify(DataKind.savings);
  });

  Future<void> deleteGoal(String id) => guard(() async {
    await _db.from('savings_goals').delete().eq('id', id);
    _sync.notify(DataKind.savings);
  });

  Future<List<SavingsEntry>> entries({String? goalId}) => guard(() async {
    var q = _db.from('savings_entries').select();
    if (goalId != null) q = q.eq('goal_id', goalId);
    final rows = await q.order('saved_on', ascending: false);
    return rows.map(SavingsEntry.fromMap).toList();
  });

  Future<void> addEntry({
    required String goalId,
    required double amount,
    required DateTime savedOn,
    String? note,
  }) => guard(() async {
    await _db.from('savings_entries').insert({
      'goal_id': goalId,
      'amount': amount,
      'saved_on': dateOnly(savedOn),
      'note': (note?.trim().isEmpty ?? true) ? null : note!.trim(),
    });
    _sync.notify(DataKind.savings);
  });

  Future<void> deleteEntry(String id) => guard(() async {
    await _db.from('savings_entries').delete().eq('id', id);
    _sync.notify(DataKind.savings);
  });
}
