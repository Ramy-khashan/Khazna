part of 'goal_details_bloc.dart';

class GoalDetailsState extends Equatable {
  const GoalDetailsState({
    this.entries = const [],
    this.deleted = false,
    this.notice = '',
    this.status = RequestStatus.loading,
  });

  final List<SavingsEntry> entries;

  final bool deleted;
  final String notice;
  final RequestStatus status;

  GoalDetailsState copyWith({
    List<SavingsEntry>? entries,
    bool? deleted,
    String? notice,
    RequestStatus? status,
  }) {
    return GoalDetailsState(
      entries: entries ?? this.entries,
      deleted: deleted ?? this.deleted,
      notice: notice ?? this.notice,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [entries, deleted, notice, status];
}
