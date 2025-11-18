import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_breaking/l10n/app_localizations.dart';

import '../../domain/entities/app_theme_mode.dart';
import '../cubit/settings/settings_cubit.dart';

class SettingsDrawer extends StatelessWidget {
  const SettingsDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Drawer(
      child: SafeArea(
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, state) {
            final cubit = context.read<SettingsCubit>();
            final theme = Theme.of(context);
            return ListView(
              padding: EdgeInsets.zero,
              children: [
                _DrawerHeader(l10n: l10n),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.drawerTheme,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      SegmentedButton<AppThemeMode>(
                        style: ButtonStyle(
                          visualDensity:
                              const VisualDensity(horizontal: -2, vertical: -2),
                        ),
                        segments: [
                          ButtonSegment(
                            value: AppThemeMode.system,
                            label: Text(l10n.drawerThemeSystem),
                            icon: const Icon(Icons.auto_mode_rounded),
                          ),
                          ButtonSegment(
                            value: AppThemeMode.light,
                            label: Text(l10n.drawerThemeLight),
                            icon: const Icon(Icons.light_mode_rounded),
                          ),
                          ButtonSegment(
                            value: AppThemeMode.dark,
                            label: Text(l10n.drawerThemeDark),
                            icon: const Icon(Icons.dark_mode_rounded),
                          ),
                        ],
                        selected: {state.appThemeMode},
                        onSelectionChanged: (selection) {
                          cubit.changeTheme(selection.first);
                        },
                      ),
                      const SizedBox(height: 24),
                      Text(
                        l10n.drawerLanguage,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      ..._languageOptions(l10n).map(
                        (option) => ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(option.label),
                          trailing: AnimatedOpacity(
                            duration: const Duration(milliseconds: 200),
                            opacity:
                                state.localeCode == option.value ? 1 : 0,
                            child: Icon(
                              Icons.check_circle_rounded,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          onTap: () => cubit.changeLanguage(option.value),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  List<_LanguageOption> _languageOptions(AppLocalizations l10n) => [
        _LanguageOption(null, l10n.drawerLanguageSystem),
        _LanguageOption('en', l10n.drawerLanguageEnglish),
        _LanguageOption('ar', l10n.drawerLanguageArabic),
      ];
}

class _LanguageOption {
  const _LanguageOption(this.value, this.label);

  final String? value;
  final String label;
}

class _DrawerHeader extends StatelessWidget {
  const _DrawerHeader({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DrawerHeader(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.secondary,
          ],
        ),
      ),
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              l10n.drawerTitle,
              style: theme.textTheme.headlineSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.drawerDescription,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


