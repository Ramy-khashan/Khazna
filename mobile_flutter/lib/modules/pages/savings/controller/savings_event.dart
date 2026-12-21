part of 'savings_bloc.dart';

sealed class SavingsEvent extends Equatable {
  const SavingsEvent();
  @override
  List<Object?> get props => [];
}

final class SavingsStarted extends SavingsEvent {
  const SavingsStarted();
}

final class SavingsRefreshed extends SavingsEvent {
  const SavingsRefreshed();
}

final class SavingsGoalSaved extends SavingsEvent {
  const SavingsGoalSaved({
    this.id,
    required this.name,
    this.target,
    this.deadline,
  });
  final String? id;
  final String name;
  final double? target;
  final DateTime? deadline;
  @override
  List<Object?> get props => [id, name, target, deadline];
}

final class SavingsNoticeConsumed extends SavingsEvent {
  const SavingsNoticeConsumed();
}
