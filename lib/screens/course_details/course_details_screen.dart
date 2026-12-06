import 'package:flutter/material.dart';

import '../../core/app_theme.dart';
import '../../data/app_data.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/course_model.dart';
import '../../models/lecture_model.dart';
import '../../widgets/app_bell_button.dart';
import '../../widgets/app_progress.dart';
import '../../widgets/book_glyph.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/page_header.dart';
import '../../widgets/responsive.dart';

class CourseDetailsScreen extends StatefulWidget {
  const CourseDetailsScreen({super.key, required this.course});

  final CourseModel course;

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  int _selectedTab = 0;

  void _showDownloaded() {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.downloadStarted)),
      );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final languageCode = loc.localeName;
    final course = widget.course;
    final percent = (course.progress * 100).round();
    final lectures = AppData.lecturesForCourse(course.code);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 32),
          child: ResponsiveCenter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(height: 14),
                PageHeader(showBack: true, title: loc.courseDetailsTitle),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Theme.of(context).dividerColor),
                  ),
                  child: Column(
                    children: <Widget>[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          IconTile(
                            iconWidget: BookGlyph(
                              color: course.color,
                              size: 34,
                            ),
                            color: course.color,
                            size: 58,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  course.name(languageCode),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w700,
                                    color: Theme.of(
                                      context,
                                    ).textTheme.bodyLarge!.color,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Row(
                                  children: <Widget>[
                                    Icon(
                                      Icons.person_outline_rounded,
                                      size: 14,
                                      color: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium!.color,
                                    ),
                                    const SizedBox(width: 4),
                                    Flexible(
                                      child: Text(
                                        course.doctorName(languageCode),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          color: Theme.of(
                                            context,
                                          ).textTheme.bodyMedium!.color,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          AppPill(label: course.code),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              '${course.creditHours} ${loc.creditHours}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(
                                  context,
                                ).textTheme.bodyMedium!.color,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${loc.completionRate} $percent%',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: Theme.of(
                                context,
                              ).textTheme.bodyLarge!.color,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      AppProgressBar(
                        value: course.progress,
                        color: course.color,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Theme.of(context).dividerColor),
                  ),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: _TabButton(
                          label: loc.lectures,
                          selected: _selectedTab == 0,
                          onTap: () => setState(() => _selectedTab = 0),
                        ),
                      ),
                      Expanded(
                        child: _TabButton(
                          label: loc.references,
                          selected: _selectedTab == 1,
                          onTap: () => setState(() => _selectedTab = 1),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: _selectedTab == 0
                      ? _LecturesTab(
                          key: const ValueKey<String>('lectures'),
                          lectures: lectures,
                          languageCode: languageCode,
                          onDownload: _showDownloaded,
                        )
                      : _ReferencesTab(
                          key: const ValueKey<String>('references'),
                          course: course,
                          onDownload: _showDownloaded,
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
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
      color: selected ? theme.colorScheme.primary : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 46,
          alignment: Alignment.center,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : theme.textTheme.bodyLarge!.color,
            ),
          ),
        ),
      ),
    );
  }
}

class _LecturesTab extends StatelessWidget {
  const _LecturesTab({
    super.key,
    required this.lectures,
    required this.languageCode,
    required this.onDownload,
  });

  final List<LectureModel> lectures;
  final String languageCode;
  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;

    if (lectures.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 36),
        child: Center(
          child: Text(
            loc.noLectures,
            style: TextStyle(color: theme.textTheme.bodyMedium!.color),
          ),
        ),
      );
    }

    return Column(
      children: <Widget>[
        for (final lecture in lectures) ...<Widget>[
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.dividerColor),
            ),
            child: Row(
              children: <Widget>[
                IconTile(
                  icon: Icons.description_outlined,
                  color: AppTheme.red,
                  size: 50,
                  radius: 14,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        loc.lectureNumber(lecture.number),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: theme.textTheme.bodyLarge!.color,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        lecture.title(languageCode),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: theme.textTheme.bodyMedium!.color,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'PDF · ${lecture.size}',
                        style: TextStyle(
                          fontSize: 11,
                          color: theme.textTheme.bodyMedium!.color,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Material(
                  color: AppTheme.warmOrange.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    onTap: onDownload,
                    borderRadius: BorderRadius.circular(12),
                    child: const SizedBox(
                      width: 44,
                      height: 44,
                      child: Icon(
                        Icons.download_rounded,
                        color: AppTheme.warmOrange,
                        size: 22,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _ReferencesTab extends StatelessWidget {
  const _ReferencesTab({
    super.key,
    required this.course,
    required this.onDownload,
  });

  final CourseModel course;
  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 28, 22, 22),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        children: <Widget>[
          IconTile(
            icon: Icons.insert_drive_file_outlined,
            color: AppTheme.red,
            size: 92,
            radius: 26,
            iconSize: 42,
          ),
          const SizedBox(height: 20),
          Text(
            loc.fullCourseFile,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: theme.textTheme.bodyLarge!.color,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            loc.fullCourseFileDescription,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              height: 1.7,
              color: theme.textTheme.bodyMedium!.color,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '${course.fullFileName} · ${course.fullFileSize}',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11.5,
              color: theme.textTheme.bodyMedium!.color,
            ),
          ),
          const SizedBox(height: 22),
          CustomButton(
            label: loc.downloadFile,
            icon: Icons.download_rounded,
            onPressed: onDownload,
          ),
        ],
      ),
    );
  }
}
