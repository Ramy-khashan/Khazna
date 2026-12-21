part of 'categories_bloc.dart';

class CategoriesState extends Equatable {
  const CategoriesState({
    this.categories = const [],
    this.notice = '',
    this.status = RequestStatus.loading,
  });

  final List<Category> categories;
  final String notice;
  final RequestStatus status;

  Category? byId(String? id) => categories.where((c) => c.id == id).firstOrNull;

  CategoriesState copyWith({
    List<Category>? categories,
    String? notice,
    RequestStatus? status,
  }) {
    return CategoriesState(
      categories: categories ?? this.categories,
      notice: notice ?? this.notice,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [categories, notice, status];
}
