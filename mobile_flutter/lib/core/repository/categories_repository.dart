import 'package:supabase_flutter/supabase_flutter.dart';

import '../constants/app_enum.dart';
import 'api_exception.dart';
import 'data_sync.dart';
import 'models/finance_models.dart';

class CategoriesRepository {
  CategoriesRepository(this._db, this._sync);

  final SupabaseClient _db;
  final DataSync _sync;

  Future<List<Category>> categories() => guard(() async {
    final rows = await _db.from('categories').select().order('created_at');
    return rows.map(Category.fromMap).toList();
  });

  Future<void> addCategory(String name, String icon, String color) =>
      guard(() async {
        await _db.from('categories').insert({
          'name': name.trim(),
          'icon': icon,
          'color': color,
        });
        _sync.notify(DataKind.categories);
      });

  Future<void> updateCategory(
    String id, {
    required String name,
    required String icon,
    required String color,
  }) => guard(() async {
    await _db
        .from('categories')
        .update({'name': name.trim(), 'icon': icon, 'color': color})
        .eq('id', id);
    _sync.notify(DataKind.categories);
  });

  Future<void> deleteCategory(String id) => guard(() async {
    await _db.from('categories').delete().eq('id', id);
    _sync
      ..notify(DataKind.categories)
      ..notify(DataKind.expenses);
  });
}
