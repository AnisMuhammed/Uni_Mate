import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_theme.dart';
import '../../core/date_helpers.dart';
import '../../core/localization_helpers.dart';
import '../../data/student_state.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/api_models.dart';
import '../../models/course_model.dart';
import '../../widgets/app_bell_button.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/app_progress.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/error_view.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/responsive.dart';
import '../course_details/course_details_screen.dart';
import '../grades/grades_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    this.onOpenTab,
    this.onOpenAnnouncements,
    this.now,
  });

  final ValueChanged<int>? onOpenTab;
  final VoidCallback? onOpenAnnouncements;

  /// Injectable clock so screenshots are not affected by the time of day.
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;
    final state = context.watch<StudentState>();
    final student = state.student;
    final stats = state.dashboard?.stats;
    final courses = state.courses.take(6).toList(growable: false);
    final clock = now ?? DateTime.now();
    final loading =
        state.dashboardStatus == LoadStatus.loading && state.dashboard == null;
    final failed =
        state.dashboardStatus == LoadStatus.error && state.dashboard == null;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await Future.wait(<Future<void>>[
              state.loadDashboard(),
              state.loadCourses(),
              state.loadAnnouncements(),
            ]);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 28),
            child: ResponsiveCenter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(height: 14),
                  _buildTopBar(context, loc, state),
                  const SizedBox(height: 26),
                  Text(
                    '${greeting(loc, now: clock)}${loc.localeName == 'ar' ? '،' : ','} '
                    '${student?.name ?? ''}',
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
                    '${fullDate(context, clock)} · '
                    '${student?.department(loc.localeName) ?? ''}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      color: theme.textTheme.bodyMedium!.color,
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (loading)
                    const LoadingView()
                  else if (failed)
                    ErrorView(
                      message: state.dashboardError,
                      onRetry: state.loadDashboard,
                    )
                  else ...<Widget>[
                    _buildHeroCard(context, loc, state, stats),
                    const SizedBox(height: 20),
                    _buildProgressCard(context, loc, state, courses),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(
    BuildContext context,
    AppLocalizations loc,
    StudentState state,
  ) {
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
          count: state.unreadAnnouncements,
          onPressed: onOpenAnnouncements ?? () {},
        ),
      ],
    );
  }

  Widget _buildHeroCard(
    BuildContext context,
    AppLocalizations loc,
    StudentState state,
    DashboardStats? stats,
  ) {
    final compact = AppLayout.isCompact(context);
    final gpa = stats?.cumulativeGpa ?? 0;
    final progress = stats?.progress ?? 0;
    final completed = stats?.completedCredits ?? 0;
    final level = state.student?.level ?? 0;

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
                value: progress,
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
                        gpa.toStringAsFixed(2),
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
              Expanded(child: _HeroPill(text: loc.creditHoursValue(completed))),
              const SizedBox(width: 6),
              Expanded(child: _HeroPill(text: loc.levelValue(level))),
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

  Widget _buildProgressCard(
    BuildContext context,
    AppLocalizations loc,
    StudentState state,
    List<CourseModel> courses,
  ) {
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
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  state.semester,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.textTheme.bodyMedium!.color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: theme.dividerColor, height: 1),
          if (state.coursesStatus == LoadStatus.loading && courses.isEmpty)
            const LoadingView(padding: EdgeInsets.all(20))
          else if (state.coursesStatus == LoadStatus.error && courses.isEmpty)
            ErrorView(message: state.coursesError, onRetry: state.loadCourses)
          else if (courses.isEmpty)
            EmptyState(icon: Icons.menu_book_outlined, message: loc.noCourses)
          else
            for (var index = 0; index < courses.length; index++) ...<Widget>[
              if (index > 0) Divider(color: theme.dividerColor, height: 1),
              _CourseRow(
                course: courses[index],
                languageCode: languageCode,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) =>
                        CourseDetailsScreen(course: courses[index]),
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

class _CourseRow extends StatelessWidget {
  const _CourseRow({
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
    final loc = AppLocalizations.of(context)!;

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
              Text(
                loc.creditHoursValue(course.creditHours),
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: theme.textTheme.bodyMedium!.color,
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 11,
                color: theme.textTheme.bodyMedium!.color,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
