import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/app_theme.dart';
import '../../data/student_state.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/grade_model.dart';
import '../../widgets/error_view.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/page_header.dart';
import '../../widgets/responsive.dart';

class GradesScreen extends StatefulWidget {
  const GradesScreen({super.key});

  @override
  State<GradesScreen> createState() => _GradesScreenState();
}

class _GradesScreenState extends State<GradesScreen> {
  int _selectedSemester = 0;

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;
    final languageCode = loc.localeName;
    final state = context.watch<StudentState>();
    final semesters = state.gradeSemesters;
    final safeIndex = semesters.isEmpty
        ? 0
        : _selectedSemester.clamp(0, semesters.length - 1);
    final group = semesters.isEmpty ? null : semesters[safeIndex];
    final grades = group?.grades ?? const <GradeModel>[];
    final hours = group?.credits ?? 0;
    final gpa = state.gradesData?.cumulativeGpa ?? 0;
    final loading =
        state.gradesStatus == LoadStatus.loading && semesters.isEmpty;
    final failed = state.gradesStatus == LoadStatus.error && semesters.isEmpty;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: state.loadGrades,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 32),
            child: ResponsiveCenter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(height: 14),
                  PageHeader(showBack: true, title: loc.gradesAndGpa),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 28,
                    ),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: theme.dividerColor),
                    ),
                    child: Column(
                      children: <Widget>[
                        Text(
                          loc.gpa,
                          style: TextStyle(
                            fontSize: 15,
                            color: theme.textTheme.bodyMedium!.color,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          gpa.toStringAsFixed(2),
                          style: TextStyle(
                            fontSize: 54,
                            height: 1.1,
                            fontWeight: FontWeight.w700,
                            color: theme.textTheme.bodyLarge!.color,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withValues(
                              alpha: 0.1,
                            ),
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              const Icon(
                                Icons.trending_up_rounded,
                                color: AppTheme.warmOrange,
                                size: 19,
                              ),
                              const SizedBox(width: 7),
                              Flexible(
                                child: Text(
                                  loc.excellentPerformance,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.warmOrange,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    height: 46,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: <Widget>[
                        for (
                          var index = 0;
                          index < semesters.length;
                          index++
                        ) ...[
                          if (index > 0) const SizedBox(width: 8),
                          _SemesterChip(
                            label: semesters[index].semester,
                            selected: safeIndex == index,
                            onTap: () =>
                                setState(() => _selectedSemester = index),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          loc.academicRecord,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                            color: theme.textTheme.bodyLarge!.color,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          loc.hoursCount(hours),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: theme.textTheme.bodyLarge!.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  if (loading)
                    const LoadingView()
                  else if (failed)
                    ErrorView(
                      message: state.gradesError,
                      onRetry: state.loadGrades,
                    )
                  else if (grades.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 36),
                      child: Center(
                        child: Text(
                          loc.noGrades,
                          style: TextStyle(
                            color: theme.textTheme.bodyMedium!.color,
                          ),
                        ),
                      ),
                    )
                  else
                    for (final grade in grades) ...<Widget>[
                      _GradeCard(grade: grade, languageCode: languageCode),
                      const SizedBox(height: 12),
                    ],
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: theme.dividerColor),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => _showMessage(loc.printStarted),
                        borderRadius: BorderRadius.circular(16),
                        child: SizedBox(
                          height: 56,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Icon(
                                Icons.print_outlined,
                                size: 21,
                                color: theme.textTheme.bodyLarge!.color,
                              ),
                              const SizedBox(width: 9),
                              Flexible(
                                child: Text(
                                  loc.printAcademicRecord,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: theme.textTheme.bodyLarge!.color,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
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

class _SemesterChip extends StatelessWidget {
  const _SemesterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: selected ? theme.colorScheme.primary : theme.cardColor,
      borderRadius: BorderRadius.circular(23),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(23),
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(23),
            border: Border.all(
              color: selected ? theme.colorScheme.primary : theme.dividerColor,
            ),
          ),
          child: Text(
            label,
            maxLines: 1,
            style: TextStyle(
              fontSize: 14.5,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
              color: selected ? Colors.white : theme.textTheme.bodyLarge!.color,
            ),
          ),
        ),
      ),
    );
  }
}

class _GradeCard extends StatelessWidget {
  const _GradeCard({required this.grade, required this.languageCode});

  final GradeModel grade;
  final String languageCode;

  Color _gradeColor(ColorScheme scheme) {
    return switch (grade.letterGrade) {
      'A+' => AppTheme.green,
      'A' => AppTheme.blue,
      'A-' => AppTheme.teal,
      'B+' => AppTheme.orange,
      _ => scheme.primary,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 72,
            child: Column(
              children: <Widget>[
                Text(
                  grade.letterGrade,
                  style: TextStyle(
                    fontSize: 27,
                    height: 1.2,
                    fontWeight: FontWeight.w700,
                    color: _gradeColor(theme.colorScheme),
                  ),
                ),
                Text(
                  '${grade.score}%',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    color: theme.textTheme.bodyMedium!.color,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(width: 1, height: 62, color: theme.dividerColor),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  grade.name(languageCode),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: theme.textTheme.bodyLarge!.color,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        grade.courseCode,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: theme.textTheme.bodyLarge!.color,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        '${grade.hours} ${AppLocalizations.of(context)!.hours}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          color: theme.textTheme.bodyMedium!.color,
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
    );
  }
}
