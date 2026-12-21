import 'package:flutter/widgets.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../../core/constants/app_strings.dart';

/// Tabs shared by the bottom bar (phone portrait) and the side rail (tablet / landscape):
/// (outline icon, filled icon for the selected state, label key).
const navTabs = <(IconData, IconData, String)>[
  (PhosphorIconsRegular.house, PhosphorIconsFill.house, AppStrings.navHome),
  (
    PhosphorIconsRegular.receipt,
    PhosphorIconsFill.receipt,
    AppStrings.navExpenses,
  ),
  (
    PhosphorIconsRegular.piggyBank,
    PhosphorIconsFill.piggyBank,
    AppStrings.navSavings,
  ),
  (
    PhosphorIconsRegular.chartDonut,
    PhosphorIconsFill.chartDonut,
    AppStrings.navStats,
  ),
  (PhosphorIconsRegular.gear, PhosphorIconsFill.gear, AppStrings.navSettings),
];
