import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/request_view.dart';
import '../../../../core/components/responsive_split_view.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/common_fun.dart';
import '../../../../core/funcations/translation.dart';
import '../../categories/view/categories_card.dart';
import '../controller/settings_bloc.dart';
import 'widget/account_card.dart';
import 'widget/admin_card.dart';
import 'widget/appearance_card.dart';
import 'widget/salary_card.dart';
import 'widget/security_card.dart';
import 'widget/section_header.dart';
import 'widget/signout_button.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SettingsBloc, SettingsState>(
      listenWhen: (previous, current) =>
          current.notice.isNotEmpty && previous.notice != current.notice,
      listener: (context, state) {
        AppToast(state.notice, isError: state.noticeError);
        context.read<SettingsBloc>().add(const SettingsNoticeConsumed());
      },
      child: Scaffold(
        appBar: AppBar(title: Text(AppStrings.navSettings.trans)),
        body: BlocBuilder<SettingsBloc, SettingsState>(
          buildWhen: (previous, current) => previous.status != current.status,
          builder: (context, state) => RequestView(
            status: state.status,
            onRetry: () =>
                context.read<SettingsBloc>().add(const SettingsRefreshed()),
            child: ResponsiveSplitView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              gap: 0,
              start: [
                SectionHeader(AppStrings.account.trans),
                const AccountCard(),
                SectionHeader(AppStrings.appearance.trans),
                const AppearanceCard(),
                SectionHeader(AppStrings.salaryOptional.trans),
                const SalaryCard(),
              ],
              end: [
                SectionHeader(AppStrings.securityPrivacy.trans),
                const SecurityCard(),
                SectionHeader(AppStrings.categories.trans),
                const CategoriesCard(),
                const AdminCard(),
                const SizedBox(height: 24),
                const SignOutButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
