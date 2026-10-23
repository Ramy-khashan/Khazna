import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../config/app_controller/app_controller_bloc.dart';
import '../../../../../core/components/section_card.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/funcations/translation.dart';

class AppearanceCard extends StatelessWidget {
  const AppearanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = context.select<AppControllerBloc, ThemeMode>(
      (bloc) => bloc.state.themeMode,
    );
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(AppStrings.theme.trans),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(
                value: ThemeMode.system,
                icon: const Icon(Icons.brightness_auto),
                label: Text(AppStrings.themeSystem.trans),
              ),
              ButtonSegment(
                value: ThemeMode.light,
                icon: const Icon(Icons.light_mode),
                label: Text(AppStrings.themeLight.trans),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                icon: const Icon(Icons.dark_mode),
                label: Text(AppStrings.themeDark.trans),
              ),
            ],
            selected: {mode},
            onSelectionChanged: (s) => context.read<AppControllerBloc>().add(
              AppThemeModeChanged(s.first),
            ),
          ),
          const SizedBox(height: 16),
          Text(AppStrings.language.trans),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            showSelectedIcon: false,
            // Language names are shown in their own language.
            segments: const [
              ButtonSegment(value: 'ar', label: Text('العربية')),
              ButtonSegment(value: 'en', label: Text('English')),
            ],
            selected: {locale(context).languageCode},
            onSelectionChanged: (s) => changeLanguage(context, s.first),
          ),
        ],
      ),
    );
  }
}
