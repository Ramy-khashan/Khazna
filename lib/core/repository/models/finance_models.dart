double _num(Object? v) => v == null ? 0 : (v as num).toDouble();
DateTime _date(Object? v) => DateTime.parse(v as String);
String dateOnly(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

class Profile {
  final String id;
  final String? displayName;
  final String currency;
  final bool salaryEnabled;
  final double? monthlySalary;

  const Profile({
    required this.id,
    required this.displayName,
    required this.currency,
    required this.salaryEnabled,
    required this.monthlySalary,
  });

  double? get effectiveSalary =>
      salaryEnabled && monthlySalary != null ? monthlySalary : null;

  factory Profile.fromMap(Map<String, dynamic> m) => Profile(
    id: m['id'] as String,
    displayName: m['display_name'] as String?,
    currency: m['currency'] as String,
    salaryEnabled: m['salary_enabled'] as bool,
    monthlySalary: m['monthly_salary'] == null
        ? null
        : _num(m['monthly_salary']),
  );
}

class Category {
  final String id;
  final String name;
  final String icon;
  final String color;

  const Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });

  factory Category.fromMap(Map<String, dynamic> m) => Category(
    id: m['id'] as String,
    name: m['name'] as String,
    icon: m['icon'] as String,
    color: m['color'] as String,
  );
}

class Expense {
  final String id;
  final String? categoryId;
  final double amount;
  final String? note;
  final DateTime spentOn;
  final String? receiptPath;

  const Expense({
    required this.id,
    required this.categoryId,
    required this.amount,
    required this.note,
    required this.spentOn,
    required this.receiptPath,
  });

  factory Expense.fromMap(Map<String, dynamic> m) => Expense(
    id: m['id'] as String,
    categoryId: m['category_id'] as String?,
    amount: _num(m['amount']),
    note: m['note'] as String?,
    spentOn: _date(m['spent_on']),
    receiptPath: m['receipt_path'] as String?,
  );
}

class SavingsGoal {
  final String id;
  final String name;
  final double? targetAmount;
  final DateTime? deadline;
  final double saved;

  const SavingsGoal({
    required this.id,
    required this.name,
    required this.targetAmount,
    required this.deadline,
    required this.saved,
  });

  factory SavingsGoal.fromMap(
    Map<String, dynamic> m, {
    required double saved,
  }) => SavingsGoal(
    id: m['id'] as String,
    name: m['name'] as String,
    targetAmount: m['target_amount'] == null ? null : _num(m['target_amount']),
    deadline: m['deadline'] == null ? null : _date(m['deadline']),
    saved: saved,
  );

  double? get perMonthNeeded {
    if (targetAmount == null || deadline == null) return null;
    final left = targetAmount! - saved;
    if (left <= 0) return null;
    final now = DateTime.now();
    final months =
        (deadline!.year - now.year) * 12 + deadline!.month - now.month + 1;
    return left / (months < 1 ? 1 : months);
  }

  double? get progress => targetAmount == null
      ? null
      : (saved / targetAmount!).clamp(0, 1).toDouble();
}

class SavingsEntry {
  final String id;
  final String goalId;
  final double amount;
  final String? note;
  final DateTime savedOn;

  const SavingsEntry({
    required this.id,
    required this.goalId,
    required this.amount,
    required this.note,
    required this.savedOn,
  });

  factory SavingsEntry.fromMap(Map<String, dynamic> m) => SavingsEntry(
    id: m['id'] as String,
    goalId: m['goal_id'] as String,
    amount: _num(m['amount']),
    note: m['note'] as String?,
    savedOn: _date(m['saved_on']),
  );
}
