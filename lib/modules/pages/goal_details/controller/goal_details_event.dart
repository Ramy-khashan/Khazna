part of 'goal_details_bloc.dart';

sealed class GoalDetailsEvent extends Equatable {
  const GoalDetailsEvent();
  @override
  List<Object?> get props => [];
}

final class GoalDetailsStarted extends GoalDetailsEvent {
  const GoalDetailsStarted();
}

final class GoalDetailsRefreshed extends GoalDetailsEvent {
  const GoalDetailsRefreshed();
}

final class GoalEntryAdded extends GoalDetailsEvent {
  const GoalEntryAdded({
    required this.amount,
    required this.deposit,
    this.note,
  });
  final double amount;

  final bool deposit;
  final String? note;
  @override
  List<Object?> get props => [amount, deposit, note];
}

final class GoalEntryDeleted extends GoalDetailsEvent {
  const GoalEntryDeleted(this.id);
  final String id;
  @override
  List<Object?> get props => [id];
}

final class GoalDeleted extends GoalDetailsEvent {
  const GoalDeleted();
}

final class GoalDetailsNoticeConsumed extends GoalDetailsEvent {
  const GoalDetailsNoticeConsumed();
}
