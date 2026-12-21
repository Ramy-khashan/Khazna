part of 'savings_bloc.dart';

class SavingsState extends Equatable {
  const SavingsState({
    this.goals = const [],
    this.notice = '',
    this.status = RequestStatus.loading,
  });

  final List<SavingsGoal> goals;
  final String notice;
  final RequestStatus status;

  double get total => goals.fold(0, (s, g) => s + g.saved);

  SavingsGoal? byId(String id) => goals.where((g) => g.id == id).firstOrNull;

  SavingsState copyWith({
    List<SavingsGoal>? goals,
    String? notice,
    RequestStatus? status,
  }) {
    return SavingsState(
      goals: goals ?? this.goals,
      notice: notice ?? this.notice,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [goals, notice, status];
}
