import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../config/router/app_router_key.dart';
import '../../../../../core/components/section_card.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/router_handler.dart';
import '../../../../../core/funcations/translation.dart';
import '../../controller/settings_bloc.dart';
import 'section_header.dart';

/// Only rendered for accounts that `is_app_admin()` approves.
class AdminCard extends StatelessWidget {
  const AdminCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isAdmin = context.select<SettingsBloc, bool>(
      (bloc) => bloc.state.isAdmin,
    );
    if (!isAdmin) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(AppStrings.admin.trans),
        SectionCard(
          padding: EdgeInsets.zero,
          child: ListTile(
            leading: const Icon(PhosphorIconsRegular.downloadSimple),
            title: Text(AppStrings.appVersions.trans),
            subtitle: Text(AppStrings.appVersionsSubtitle.trans),
            trailing: const Icon(PhosphorIconsRegular.caretRight),
            onTap: () =>
                RouterHandler.navigate(context, AppRouterKeys.appVersions),
          ),
        ),
      ],
    );
  }
}
