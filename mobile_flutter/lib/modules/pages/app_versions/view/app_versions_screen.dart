import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/confirm_dialog.dart';
import '../../../../core/components/empty_hint.dart';
import '../../../../core/components/request_view.dart';
import '../../../../core/components/responsive_split_view.dart';
import '../../../../core/components/section_card.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/secrets.dart';
import '../../../../core/funcations/common_fun.dart';
import '../../../../core/funcations/translation.dart';
import '../../../../core/repository/models/app_version.dart';
import '../../settings/view/widget/section_header.dart';
import '../controller/app_versions_bloc.dart';
import 'widget/version_dialog.dart';

/// Admin-only: enable or block app builds per platform (force update).
class AppVersionsScreen extends StatelessWidget {
  const AppVersionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppVersionsBloc, AppVersionsState>(
      listenWhen: (previous, current) =>
          current.notice.isNotEmpty && previous.notice != current.notice,
      listener: (context, state) {
        AppToast(state.notice, isError: true);
        context.read<AppVersionsBloc>().add(const AppVersionsNoticeConsumed());
      },
      builder: (context, state) {
        final bloc = context.read<AppVersionsBloc>();
        return Scaffold(
          appBar: AppBar(title: Text(AppStrings.appVersions.trans)),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => showVersionDialog(context),
            icon: const Icon(PhosphorIconsRegular.plus),
            label: Text(AppStrings.newVersion.trans),
          ),
          body: RequestView(
            status: state.status,
            onRetry: () => bloc.add(const AppVersionsStarted()),
            child: RefreshIndicator(
              onRefresh: () async => bloc.add(const AppVersionsStarted()),
              child: ResponsiveSplitView(
                physics: const AlwaysScrollableScrollPhysics(),
                gap: 0,
                start: [
                  const SectionHeader('Android'),
                  _VersionList(state.of('android')),
                ],
                end: [
                  const SectionHeader('iOS'),
                  _VersionList(state.of('ios')),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _VersionList extends StatelessWidget {
  const _VersionList(this.versions);
  final List<AppVersion> versions;

  @override
  Widget build(BuildContext context) {
    if (versions.isEmpty) return const EmptyHint(AppStrings.noVersions);
    return SectionCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          for (final (i, v) in versions.indexed) ...[
            if (i > 0) const Divider(height: 1),
            _VersionTile(v),
          ],
        ],
      ),
    );
  }
}

class _VersionTile extends StatelessWidget {
  const _VersionTile(this.v);
  final AppVersion v;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<AppVersionsBloc>();
    final isThisBuild =
        v.platform == Secrets.platform && v.version == Secrets.appVersion;
    final status = v.enabled
        ? AppStrings.versionAllowed.trans
        : AppStrings.versionBlocked.trans;
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: (v.enabled ? AppColors.success : AppColors.danger)
            .withValues(alpha: 0.15),
        child: Text(
          '${v.version}',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: v.enabled ? AppColors.success : AppColors.danger,
          ),
        ),
      ),
      title: Text(
        [status, if (isThisBuild) AppStrings.thisBuild.trans].join(' · '),
      ),
      subtitle: v.note == null ? null : Text(v.note!),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Switch(
            value: v.enabled,
            onChanged: (on) => bloc.add(AppVersionToggled(v, on)),
          ),
          IconButton(
            tooltip: AppStrings.delete.trans,
            icon: const Icon(
              PhosphorIconsRegular.trash,
              color: AppColors.danger,
            ),
            onPressed: () async {
              final ok = await confirmDelete(
                context,
                title: AppStrings.deleteVersionTitle.trans,
                message: AppStrings.cannotUndo.trans,
              );
              if (ok) bloc.add(AppVersionDeleted(v));
            },
          ),
        ],
      ),
    );
  }
}
