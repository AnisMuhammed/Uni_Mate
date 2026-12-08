import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/student_state.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/course_model.dart';
import '../../widgets/course_card.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/error_view.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/page_header.dart';
import '../../widgets/responsive.dart';
import '../course_details/course_details_screen.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CourseModel> _visibleCourses(List<CourseModel> courses) {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) {
      return courses;
    }
    return courses
        .where((course) {
          return course.nameAr.toLowerCase().contains(query) ||
              course.nameEn.toLowerCase().contains(query) ||
              course.doctorNameAr.toLowerCase().contains(query) ||
              course.doctorNameEn.toLowerCase().contains(query) ||
              course.code.toLowerCase().contains(query);
        })
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;
    final state = context.watch<StudentState>();
    final allCourses = state.courses;
    final courses = _visibleCourses(allCourses);
    final hasQuery = _searchController.text.trim().isNotEmpty;
    final loading =
        state.coursesStatus == LoadStatus.loading && allCourses.isEmpty;
    final failed =
        state.coursesStatus == LoadStatus.error && allCourses.isEmpty;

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
                    title: loc.coursesTitle,
                    subtitle: state.semester.isEmpty
                        ? loc.coursesSubtitle
                        : loc.semesterDepartment(
                            state.semester,
                            state.student?.department(loc.localeName) ?? '',
                          ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        loc.coursesCount(allCourses.length),
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    textInputAction: TextInputAction.search,
                    style: TextStyle(
                      color: theme.textTheme.bodyLarge!.color,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      hintText: loc.searchCourse,
                      prefixIcon: IconButton(
                        tooltip: hasQuery ? loc.noResults : loc.searchCourse,
                        onPressed: hasQuery
                            ? () {
                                _searchController.clear();
                                setState(() {});
                              }
                            : null,
                        icon: Icon(
                          hasQuery ? Icons.close_rounded : Icons.search_rounded,
                          color: theme.textTheme.bodyMedium!.color,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  if (loading)
                    const LoadingView()
                  else if (failed)
                    ErrorView(
                      message: state.coursesError,
                      onRetry: state.loadCourses,
                    )
                  else if (allCourses.isEmpty)
                    EmptyState(
                      icon: Icons.menu_book_outlined,
                      message: loc.noCourses,
                    )
                  else if (courses.isEmpty)
                    EmptyState(
                      icon: Icons.search_off_rounded,
                      message: loc.noResults,
                    )
                  else
                    for (final course in courses) ...<Widget>[
                      CourseCard(
                        course: course,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) =>
                                CourseDetailsScreen(course: course),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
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
