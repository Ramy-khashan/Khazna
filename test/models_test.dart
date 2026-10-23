import 'package:flutter_test/flutter_test.dart';
import 'package:khazna/core/repository/models/finance_models.dart';

void main() {
  test('salary is ignored unless the user opted in', () {
    final p = Profile.fromMap({
      'id': 'u',
      'display_name': null,
      'currency': 'EGP',
      'salary_enabled': false,
      'monthly_salary': 20000,
    });
    expect(p.effectiveSalary, isNull);
  });

  test('goal progress is clamped to 0..1', () {
    const g = SavingsGoal(
      id: 'g',
      name: 'x',
      targetAmount: 100,
      deadline: null,
      saved: 250,
    );
    expect(g.progress, 1);
  });

  test('dateOnly pads correctly', () {
    expect(dateOnly(DateTime(2026, 3, 7)), '2026-03-07');
  });
}
