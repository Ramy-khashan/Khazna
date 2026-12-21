import { AccountModule } from './accounts/account.module.js';
import { CategoryModule } from './categories/category.module.js';
import { TransactionModule } from './transactions/transaction.module.js';
import { BudgetModule } from './budgets/budget.module.js';
import { SavingsGoalModule } from './savings-goals/savings-goal.module.js';

export const DOMAIN_MODULES = [
  AccountModule,
  CategoryModule,
  TransactionModule,
  BudgetModule,
  SavingsGoalModule,
];
