import 'package:flutter/material.dart';

import '../../core/app_theme.dart';
import '../../core/date_helpers.dart';
import '../../core/localization_helpers.dart';
import '../../data/app_data.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/course_model.dart';
import '../../widgets/app_bell_button.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/app_progress.dart';
import '../../widgets/responsive.dart';
import '../course_details/course_details_screen.dart';
import '../grades/grades_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.onOpenTab, this.onOpenAnnouncements});

  final ValueChanged<int>? onOpenTab;
  final VoidCallback? onOpenAnnouncements;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 28),
          child: ResponsiveCenter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(height: 14),
                _buildTopBar(context, loc),
                const SizedBox(height: 26),
                Text(
                  '${greeting(loc)}${loc.localeName == 'ar' ? '،' : ','} '
                  '${AppData.studentName(loc.localeName)}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 27,
                    height: 1.3,
                    fontWeight: FontWeight.w700,
                    color: theme.textTheme.bodyLarge!.color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${fullDate(context, DateTime.now())} · '
                  '${AppData.studentMajor(loc.localeName)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    color: theme.textTheme.bodyMedium!.color,
                  ),
                ),
                const SizedBox(height: 20),
                _buildHeroCard(context, loc),
                const SizedBox(height: 20),
                _buildProgressCard(context, loc),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, AppLocalizations loc) {
    final theme = Theme.of(context);

    return Row(
      children: <Widget>[
        const AppLogo(size: 46),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                loc.appName,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: theme.textTheme.bodyLarge!.color,
                  height: 1.2,
                ),
              ),
              Text(
                loc.tagline,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10.5,
                  color: theme.textTheme.bodyMedium!.color,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        AppBellButton(
          count: AppData.newAnnouncementsCount,
          onPressed: onOpenAnnouncements ?? () {},
        ),
      ],
    );
  }

  Widget _buildHeroCard(BuildContext context, AppLocalizations loc) {
    final compact = AppLayout.isCompact(context);

    return Container(
      padding: EdgeInsets.all(compact ? 16 : 20),
      decoration: BoxDecoration(
        color: AppTheme.darkPanel,
        borderRadius: BorderRadius.circular(24),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppTheme.darkPanel.withValues(alpha: 0.2),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              ProgressRing(
                value: AppData.overallProgress,
                size: compact ? 96 : 112,
                label: loc.progressLabel,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      loc.gpaCumulative,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 4),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        AppData.gpa.toStringAsFixed(2),
                        style: const TextStyle(
                          fontSize: 44,
                          height: 1.05,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: <Widget>[
                        const Icon(
                          Icons.trending_up_rounded,
                          color: AppTheme.amber,
                          size: 18,
                        ),
                        const SizedBox(width: 5),
                        Flexible(
                          child: Text(
                            loc.excellentPerformance,
                            maxLines: 2,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.amber,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: Colors.white.withValues(alpha: 0.14)),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Expanded(
                child: _HeroPill(
                  text: loc.creditHoursValue(AppData.completedHours),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _HeroPill(text: loc.levelValue(AppData.studentLevel)),
              ),
              const SizedBox(width: 6),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => const GradesScreen(),
                    ),
                  ),
                  borderRadius: BorderRadius.circular(10),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 11,
                          color: AppTheme.amber,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          loc.grades,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.amber,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCard(BuildContext context, AppLocalizations loc) {
    final theme = Theme.of(context);
    final languageCode = loc.localeName;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  loc.coursesProgress,
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                    color: theme.textTheme.bodyLarge!.color,
                  ),
                ),
              ),
              Text(
                loc.firstSemester,
                style: TextStyle(
                  fontSize: 12,
                  color: theme.textTheme.bodyMedium!.color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: theme.dividerColor, height: 1),
          for (var index = 0; index < AppData.homeCourses.length; index++) ...[
            if (index > 0) Divider(color: theme.dividerColor, height: 1),
            _CourseProgressRow(
              course: AppData.homeCourses[index],
              languageCode: languageCode,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) =>
                      CourseDetailsScreen(course: AppData.homeCourses[index]),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _HeroPill extends StatelessWidget {
  const _HeroPill({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _CourseProgressRow extends StatelessWidget {
  const _CourseProgressRow({
    required this.course,
    required this.languageCode,
    required this.onTap,
  });

  final CourseModel course;
  final String languageCode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: <Widget>[
              AccentDot(color: course.color),
              const SizedBox(width: 8),
              Expanded(
                flex: 4,
                child: Text(
                  course.name(languageCode),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: theme.textTheme.bodyLarge!.color,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 4,
                child: AppProgressBar(
                  value: course.progress,
                  color: course.color,
                  height: 7,
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 38,
                child: Text(
                  '${(course.progress * 100).round()}%',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: theme.textTheme.bodyLarge!.color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
