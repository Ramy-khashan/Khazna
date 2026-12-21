import 'package:supabase_flutter/supabase_flutter.dart';

import '../constants/app_enum.dart';
import 'api_exception.dart';
import 'data_sync.dart';
import 'models/finance_models.dart';

class ProfileRepository {
  ProfileRepository(this._db, this._sync);

  final SupabaseClient _db;
  final DataSync _sync;

  String get _uid => _db.auth.currentUser!.id;

  Future<Profile> profile() => guard(() async {
    final row = await _db.from('profiles').select().eq('id', _uid).single();
    return Profile.fromMap(row);
  });

  Future<void> updateProfile({
    String? displayName,
    String? currency,
    bool? salaryEnabled,
    double? monthlySalary,
    bool clearSalary = false,
  }) => guard(() async {
    await _db
        .from('profiles')
        .update({
          'display_name': ?displayName,
          'currency': ?currency,
          'salary_enabled': ?salaryEnabled,
          if (monthlySalary != null || clearSalary)
            'monthly_salary': clearSalary ? null : monthlySalary,
        })
        .eq('id', _uid);
    _sync.notify(DataKind.profile);
  });
}
