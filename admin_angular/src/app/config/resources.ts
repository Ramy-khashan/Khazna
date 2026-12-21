import { ResourceDef } from '../core/models';

/** Every resource shown in the dashboard. Generated from the API spec; edit freely. */
export const RESOURCES: ResourceDef[] = [
  {
    key: 'accounts',
    label: 'Accounts',
    singular: 'Account',
    icon: 'account_balance_wallet',
    route: 'accounts',
    fields: [
      {
        name: 'owner',
        label: 'Owner',
        type: 'relation',
        required: true,
        relationRoute: 'users',
        display: 'fullName'
      },
      {
        name: 'name',
        label: 'Name',
        type: 'string',
        required: true,
        list: true
      },
      {
        name: 'type',
        label: 'Type',
        type: 'enum',
        list: true,
        options: [
          'cash',
          'bank',
          'wallet',
          'card'
        ]
      },
      {
        name: 'currency',
        label: 'Currency',
        type: 'string',
        list: true
      },
      {
        name: 'balance',
        label: 'Balance',
        type: 'decimal',
        list: true
      },
      {
        name: 'isArchived',
        label: 'Is Archived',
        type: 'bool'
      }
    ]
  },
  {
    key: 'categories',
    label: 'Categories',
    singular: 'Category',
    icon: 'category',
    route: 'categories',
    fields: [
      {
        name: 'owner',
        label: 'Owner',
        type: 'relation',
        required: true,
        relationRoute: 'users',
        display: 'fullName'
      },
      {
        name: 'name',
        label: 'Name',
        type: 'string',
        required: true,
        list: true
      },
      {
        name: 'kind',
        label: 'Kind',
        type: 'enum',
        list: true,
        options: [
          'income',
          'expense'
        ]
      },
      {
        name: 'icon',
        label: 'Icon',
        type: 'string',
        list: true
      },
      {
        name: 'color',
        label: 'Color',
        type: 'string',
        list: true
      }
    ]
  },
  {
    key: 'transactions',
    label: 'Transactions',
    singular: 'Transaction',
    icon: 'swap_horiz',
    route: 'transactions',
    fields: [
      {
        name: 'owner',
        label: 'Owner',
        type: 'relation',
        required: true,
        relationRoute: 'users',
        display: 'fullName'
      },
      {
        name: 'account',
        label: 'Account',
        type: 'relation',
        required: true,
        list: true,
        relationRoute: 'accounts',
        display: 'name'
      },
      {
        name: 'category',
        label: 'Category',
        type: 'relation',
        list: true,
        relationRoute: 'categories',
        display: 'name'
      },
      {
        name: 'kind',
        label: 'Kind',
        type: 'enum',
        list: true,
        options: [
          'income',
          'expense',
          'transfer'
        ]
      },
      {
        name: 'amount',
        label: 'Amount',
        type: 'decimal',
        required: true,
        list: true
      },
      {
        name: 'occurredAt',
        label: 'Occurred At',
        type: 'date',
        required: true,
        list: true
      },
      {
        name: 'note',
        label: 'Note',
        type: 'string',
        list: true
      }
    ]
  },
  {
    key: 'budgets',
    label: 'Budgets',
    singular: 'Budget',
    icon: 'pie_chart',
    route: 'budgets',
    fields: [
      {
        name: 'owner',
        label: 'Owner',
        type: 'relation',
        required: true,
        relationRoute: 'users',
        display: 'fullName'
      },
      {
        name: 'category',
        label: 'Category',
        type: 'relation',
        required: true,
        list: true,
        relationRoute: 'categories',
        display: 'name'
      },
      {
        name: 'amount',
        label: 'Amount',
        type: 'decimal',
        required: true,
        list: true
      },
      {
        name: 'period',
        label: 'Period',
        type: 'enum',
        list: true,
        options: [
          'weekly',
          'monthly'
        ]
      },
      {
        name: 'startsAt',
        label: 'Starts At',
        type: 'date',
        required: true,
        list: true
      }
    ]
  },
  {
    key: 'savings-goals',
    label: 'Savings goals',
    singular: 'Savings Goal',
    icon: 'savings',
    route: 'savings-goals',
    fields: [
      {
        name: 'owner',
        label: 'Owner',
        type: 'relation',
        required: true,
        relationRoute: 'users',
        display: 'fullName'
      },
      {
        name: 'name',
        label: 'Name',
        type: 'string',
        required: true,
        list: true
      },
      {
        name: 'targetAmount',
        label: 'Target Amount',
        type: 'decimal',
        required: true,
        list: true
      },
      {
        name: 'savedAmount',
        label: 'Saved Amount',
        type: 'decimal',
        list: true
      },
      {
        name: 'deadline',
        label: 'Deadline',
        type: 'date',
        list: true
      }
    ]
  },
  {
    key: 'users',
    label: 'Users',
    singular: 'User',
    icon: 'group',
    route: 'users',
    canCreate: false,
    fields: [
      {
        name: 'fullName',
        label: 'Full name',
        type: 'string',
        list: true
      },
      {
        name: 'email',
        label: 'Email',
        type: 'string',
        list: true,
        readOnly: true
      },
      {
        name: 'phone',
        label: 'Phone',
        type: 'string',
        list: true
      },
      {
        name: 'role',
        label: 'Role',
        type: 'enum',
        options: [
          'admin',
          'user'
        ],
        list: true
      },
      {
        name: 'isActive',
        label: 'Active',
        type: 'bool',
        list: true
      }
    ]
  }
];
