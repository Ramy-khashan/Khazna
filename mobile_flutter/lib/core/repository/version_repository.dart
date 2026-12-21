import 'package:supabase_flutter/supabase_flutter.dart';

import '../constants/secrets.dart';
import '../funcations/print_state.dart';
import 'api_exception.dart';
import 'models/app_version.dart';

class VersionRepository {
  VersionRepository(this._db);

  final SupabaseClient _db;

  /// True only when this build's row exists in `app_versions` and is disabled.
  /// A missing row or a failed request (e.g. offline) never locks users out.
  Future<bool> isBlocked() async {
    try {
      final row = await _db
          .from('app_versions')
          .select('enabled')
          .eq('platform', Secrets.platform)
          .eq('version', Secrets.appVersion)
          .maybeSingle();
      return row != null && row['enabled'] == false;
    } catch (e) {
      printState(e);
      return false;
    }
  }

  /// Whether the signed-in user may manage versions. Decided on the server,
  /// which also enforces it through RLS; this only hides the admin UI.
  Future<bool> isAdmin() async {
    try {
      return await _db.rpc<bool>('is_app_admin');
    } catch (e) {
      printState(e);
      return false;
    }
  }

  Future<List<AppVersion>> versions() => guard(() async {
    final rows = await _db
        .from('app_versions')
        .select()
        .order('version', ascending: false);
    return rows.map(AppVersion.fromMap).toList();
  });

  Future<void> add({
    required String platform,
    required int version,
    String? note,
  }) => guard(() async {
    await _db.from('app_versions').insert({
      'platform': platform,
      'version': version,
      'note': note,
    });
  });

  Future<void> setEnabled(AppVersion v, bool enabled) => guard(() async {
    await _db
        .from('app_versions')
        .update({'enabled': enabled})
        .eq('platform', v.platform)
        .eq('version', v.version);
  });

  Future<void> delete(AppVersion v) => guard(() async {
    await _db
        .from('app_versions')
        .delete()
        .eq('platform', v.platform)
        .eq('version', v.version);
  });
}
