import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_settings.dart';
import '../../core/app_theme.dart';
import '../../data/student_state.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../widgets/app_setting_item.dart';
import '../../widgets/responsive.dart';
import '../login/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, this.onOpenAnnouncements});

  final VoidCallback? onOpenAnnouncements;

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _toggleLanguage() {
    final isArabic = localeNotifier.value.languageCode == 'ar';
    localeNotifier.value = isArabic ? const Locale('en') : const Locale('ar');
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: theme.cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(loc.logout),
          content: Text(loc.logoutQuestion),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(loc.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(
                loc.logout,
                style: const TextStyle(color: AppTheme.danger),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) {
      return;
    }
    await context.read<StudentState>().logout();
    if (!context.mounted) {
      return;
    }
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute<void>(builder: (context) => const LoginScreen()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;
    final languageCode = loc.localeName;
    final isDark = theme.brightness == Brightness.dark;
    final isArabic = languageCode == 'ar';
    final state = context.watch<StudentState>();
    final student = state.student;
    final stats = state.dashboard?.stats;
    final name = student?.name ?? '';
    final initial = student?.initial(languageCode) ?? '?';
    final gpa = (stats?.cumulativeGpa ?? 0).toStringAsFixed(2);
    final completed = stats?.completedCredits ?? 0;
    final alerts = state.unreadAnnouncements;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await Future.wait(<Future<void>>[
              state.loadDashboard(),
              state.loadAnnouncements(),
            ]);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 28),
            child: ResponsiveCenter(
              child: Column(
                children: <Widget>[
                  const SizedBox(height: 16),
                  Text(
                    loc.profileTitle,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: theme.textTheme.bodyLarge!.color,
                    ),
                  ),
                  const SizedBox(height: 22),
                  _Avatar(initial: initial),
                  const SizedBox(height: 16),
                  Text(
                    name,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: theme.textTheme.bodyLarge!.color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    loc.departmentLevel(
                      student?.department(languageCode) ?? '',
                      student?.level ?? 0,
                    ),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: theme.textTheme.bodyMedium!.color,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: _StatBox(value: gpa, label: loc.gpaShort),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatBox(value: '$completed', label: loc.hours),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatBox(value: '$alerts', label: loc.alerts),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  AppSettingItem(
                    icon: Icons.person_outline_rounded,
                    title: loc.personalInfo,
                    onTap: () => _showMessage(context, loc.comingSoon),
                  ),
                  AppSettingItem(
                    icon: Icons.notifications_none_rounded,
                    title: loc.notifications,
                    trailing: _CountBadge(count: alerts),
                    onTap: onOpenAnnouncements ?? () {},
                  ),
                  AppSettingItem(
                    icon: Icons.language_rounded,
                    title: loc.language,
                    trailingText: isArabic
                        ? loc.languageArabic
                        : loc.languageEnglish,
                    onTap: _toggleLanguage,
                  ),
                  AppSettingItem(
                    icon: Icons.dark_mode_outlined,
                    title: loc.darkMode,
                    showChevron: false,
                    onTap: () => themeNotifier.value = isDark
                        ? ThemeMode.light
                        : ThemeMode.dark,
                    trailing: Switch(
                      value: isDark,
                      activeThumbColor: theme.colorScheme.primary,
                      activeTrackColor: theme.colorScheme.primary.withValues(
                        alpha: 0.4,
                      ),
                      onChanged: (value) {
                        themeNotifier.value = value
                            ? ThemeMode.dark
                            : ThemeMode.light;
                      },
                    ),
                  ),
                  AppSettingItem(
                    icon: Icons.shield_outlined,
                    title: loc.privacy,
                    onTap: () => _showMessage(context, loc.comingSoon),
                  ),
                  AppSettingItem(
                    icon: Icons.settings_outlined,
                    title: loc.settings,
                    onTap: () => _showMessage(context, loc.comingSoon),
                  ),
                  AppSettingItem(
                    icon: Icons.logout_rounded,
                    title: loc.logout,
                    showChevron: false,
                    margin: EdgeInsets.zero,
                    onTap: () => _confirmLogout(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.initial});

  final String initial;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 112,
      height: 112,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: AppTheme.warmOrange.withValues(alpha: 0.16),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                initial,
                style: const TextStyle(
                  fontSize: 48,
                  height: 1,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.warmOrange,
                ),
              ),
            ),
          ),
          PositionedDirectional(
            bottom: 2,
            end: 2,
            child: Material(
              color: theme.cardColor,
              shape: CircleBorder(side: BorderSide(color: theme.dividerColor)),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () {
                  ScaffoldMessenger.of(context)
                    ..clearSnackBars()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(AppLocalizations.of(context)!.comingSoon),
                      ),
                    );
                },
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Icon(
                    Icons.photo_camera_outlined,
                    size: 18,
                    color: AppTheme.warmOrange,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 6),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        children: <Widget>[
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: theme.textTheme.bodyLarge!.color,
              ),
            ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: theme.textTheme.bodyMedium!.color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Text(
        '$count',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
