import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api_exception.dart';
import '../../core/app_theme.dart';
import '../../data/student_state.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/course_model.dart';
import '../../models/lecture_model.dart';
import '../../widgets/app_bell_button.dart';
import '../../widgets/book_glyph.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/error_view.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/page_header.dart';
import '../../widgets/responsive.dart';

class CourseDetailsScreen extends StatefulWidget {
  const CourseDetailsScreen({super.key, required this.course});

  final CourseModel course;

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  int? _downloadingId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final courseId = widget.course.id;
      if (courseId == null) {
        return;
      }
      final state = context.read<StudentState>();
      if (state.materialStatus(courseId) == LoadStatus.idle) {
        state.loadMaterials(courseId, courseCode: widget.course.code);
      }
    });
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _download(LectureModel lecture) async {
    if (_downloadingId != null) {
      return;
    }

    setState(() => _downloadingId = lecture.id);
    try {
      await context.read<StudentState>().downloadMaterial(lecture);
      if (mounted) {
        _showMessage(AppLocalizations.of(context)!.fileDownloaded);
      }
    } on ApiException catch (error) {
      if (mounted) {
        _showMessage(error.firstError);
      }
    } catch (_) {
      if (mounted) {
        _showMessage(AppLocalizations.of(context)!.downloadFailed);
      }
    } finally {
      if (mounted) {
        setState(() => _downloadingId = null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final languageCode = loc.localeName;
    final course = widget.course;
    final state = context.watch<StudentState>();
    final courseId = course.id;
    final lectures = courseId == null
        ? const <LectureModel>[]
        : state.materialsFor(courseId);
    final status = courseId == null
        ? LoadStatus.ready
        : state.materialStatus(courseId);
    final error = courseId == null ? null : state.materialError(courseId);

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            if (courseId != null) {
              await state.loadMaterials(courseId, courseCode: course.code);
            }
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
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
                            if (course.sectionName.isNotEmpty)
                              Text(
                                course.sectionName,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Theme.of(
                                    context,
                                  ).textTheme.bodyMedium!.color,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          loc.lectures,
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).textTheme.bodyLarge!.color,
                          ),
                        ),
                      ),
                      if (lectures.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(
                              context,
                            ).colorScheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '${lectures.length}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  if (status == LoadStatus.loading && lectures.isEmpty)
                    const LoadingView()
                  else if (status == LoadStatus.error && lectures.isEmpty)
                    ErrorView(
                      message: error,
                      onRetry: () {
                        if (courseId != null) {
                          state.loadMaterials(
                            courseId,
                            courseCode: course.code,
                          );
                        }
                      },
                    )
                  else if (lectures.isEmpty)
                    EmptyState(
                      icon: Icons.folder_open_outlined,
                      message: loc.noMaterials,
                    )
                  else
                    for (final lecture in lectures) ...<Widget>[
                      _MaterialCard(
                        lecture: lecture,
                        languageCode: languageCode,
                        downloading: _downloadingId == lecture.id,
                        onDownload: () => _download(lecture),
                      ),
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

class _MaterialCard extends StatelessWidget {
  const _MaterialCard({
    required this.lecture,
    required this.languageCode,
    required this.downloading,
    required this.onDownload,
  });

  final LectureModel lecture;
  final String languageCode;
  final bool downloading;
  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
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
                  lecture.title(languageCode),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: theme.textTheme.bodyLarge!.color,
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
              onTap: downloading ? null : onDownload,
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 44,
                height: 44,
                child: downloading
                    ? const Padding(
                        padding: EdgeInsets.all(12),
                        child: CircularProgressIndicator(strokeWidth: 2.2),
                      )
                    : const Icon(
                        Icons.download_rounded,
                        color: AppTheme.warmOrange,
                        size: 22,
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
