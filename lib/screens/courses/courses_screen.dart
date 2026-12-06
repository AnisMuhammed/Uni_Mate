import 'package:flutter/material.dart';

import '../../data/app_data.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/course_model.dart';
import '../../widgets/course_card.dart';
import '../../widgets/empty_state.dart';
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

  List<CourseModel> _visibleCourses(String languageCode) {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) {
      return AppData.courses;
    }
    return AppData.courses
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
    final courses = _visibleCourses(loc.localeName);
    final hasQuery = _searchController.text.trim().isNotEmpty;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 28),
          child: ResponsiveCenter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(height: 14),
                PageHeader(
                  title: loc.coursesTitle,
                  subtitle: loc.coursesSubtitle,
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
                      loc.coursesCount(AppData.courses.length),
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
                if (courses.isEmpty)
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
    );
  }
}
