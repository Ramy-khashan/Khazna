part of 'categories_bloc.dart';

sealed class CategoriesEvent extends Equatable {
  const CategoriesEvent();
  @override
  List<Object?> get props => [];
}

final class CategoriesStarted extends CategoriesEvent {
  const CategoriesStarted();
}

final class CategoriesRefreshed extends CategoriesEvent {
  const CategoriesRefreshed();
}

/// Adds a category, or updates it when [id] is given.
final class CategorySaved extends CategoriesEvent {
  const CategorySaved({
    this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
  final String? id;
  final String name;
  final String icon;
  final String color;
  @override
  List<Object?> get props => [id, name, icon, color];
}

final class CategoryDeleted extends CategoriesEvent {
  const CategoryDeleted(this.id);
  final String id;
  @override
  List<Object?> get props => [id];
}

final class CategoriesNoticeConsumed extends CategoriesEvent {
  const CategoriesNoticeConsumed();
}
