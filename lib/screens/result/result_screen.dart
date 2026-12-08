import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_theme.dart';
import '../../data/student_state.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/api_models.dart';
import '../../models/course_model.dart';
import '../../models/result_model.dart';
import '../../widgets/app_bell_button.dart';
import '../../widgets/app_progress.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/error_view.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/page_header.dart';
import '../../widgets/responsive.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final languageCode = loc.localeName;
    final state = context.watch<StudentState>();
    final results = state.results;
    final loading =
        state.coursesStatus == LoadStatus.loading && results.isEmpty;
    final failed = state.coursesStatus == LoadStatus.error && results.isEmpty;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: state.loadCourses,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 28),
            child: ResponsiveCenter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(height: 14),
                  PageHeader(
                    title: loc.myResult,
                    subtitle: state.semester.isEmpty
                        ? loc.myResultSubtitle
                        : loc.semesterDepartment(
                            state.semester,
                            state.student?.department(languageCode) ?? '',
                          ),
                  ),
                  const SizedBox(height: 20),
                  _StudentCard(
                    student: state.student,
                    languageCode: languageCode,
                  ),
                  const SizedBox(height: 16),
                  if (loading)
                    const LoadingView()
                  else if (failed)
                    ErrorView(
                      message: state.coursesError,
                      onRetry: state.loadCourses,
                    )
                  else if (results.isEmpty)
                    EmptyState(
                      icon: Icons.assignment_outlined,
                      message: loc.noGrades,
                    )
                  else
                    for (final result in results) ...<Widget>[
                      _ResultCard(result: result, languageCode: languageCode),
                      const SizedBox(height: 12),
                    ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StudentCard extends StatelessWidget {
  const _StudentCard({required this.student, required this.languageCode});

  final StudentProfile? student;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final name = student?.name ?? '';
    final initial = student?.initial(languageCode) ?? '?';

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.darkPanel,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: <Widget>[
          CircleAvatar(
            radius: 29,
            backgroundColor: AppTheme.amber,
            child: Text(
              initial,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: AppTheme.darkPanel,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 3),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    '${student?.department(languageCode) ?? ''} · '
                    '${loc.levelValue(student?.level ?? 0)}',
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: 11.5,
                      height: 1.35,
                      color: Colors.white70,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Text(
                  loc.universityNumber,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10.5,
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  student?.studentNumber ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.result, required this.languageCode});

  final ResultModel result;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;
    final color = CourseModel.colorForCode(result.courseCode);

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
              AccentDot(color: color),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  result.name(languageCode),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: theme.textTheme.bodyLarge!.color,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              AppPill(label: result.courseCode, fontSize: 13),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              Expanded(
                child: _ScoreBox(
                  label: loc.coursework,
                  value: result.coursework,
                  max: ResultModel.courseworkMax,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ScoreBox(
                  label: loc.midterm,
                  value: result.midterm,
                  max: ResultModel.midtermMax,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ScoreBox(
                  label: loc.finalExam,
                  value: result.finalScore,
                  max: ResultModel.finalMax,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScoreBox extends StatelessWidget {
  const _ScoreBox({
    required this.label,
    required this.value,
    required this.max,
  });

  final String label;
  final int value;
  final int max;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final secondary = theme.textTheme.bodyMedium!.color!;

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12, color: secondary),
          ),
          const SizedBox(height: 3),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: <Widget>[
                Text(
                  '$value',
                  style: TextStyle(
                    fontSize: 28,
                    height: 1.1,
                    fontWeight: FontWeight.w700,
                    color: theme.textTheme.bodyLarge!.color,
                  ),
                ),
                Text(
                  ' / $max',
                  style: TextStyle(fontSize: 13, color: secondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          AppProgressBar(
            value: max == 0 ? 0 : (value / max).clamp(0.0, 1.0),
            color: theme.colorScheme.primary,
            height: 6,
          ),
        ],
      ),
    );
  }
}
