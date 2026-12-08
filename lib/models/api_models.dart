import 'announcement_model.dart';
import 'course_model.dart';
import 'grade_model.dart';
import 'session_model.dart';

/// The signed-in student, as returned by `/api/v1/auth/me`.
class StudentProfile {
  const StudentProfile({
    required this.id,
    required this.name,
    required this.studentNumber,
    required this.email,
    required this.phone,
    required this.level,
    required this.levelLabel,
    required this.departmentAr,
    required this.departmentEn,
    this.photoUrl,
  });

  final int id;
  final String name;
  final String studentNumber;
  final String email;
  final String phone;
  final int level;
  final String levelLabel;
  final String departmentAr;
  final String departmentEn;
  final String? photoUrl;

  String department(String languageCode) =>
      languageCode == 'ar' ? departmentAr : departmentEn;

  String initial(String languageCode) {
    final value = name.trim();
    return value.isEmpty ? '?' : value.substring(0, 1);
  }

  factory StudentProfile.fromJson(Map<String, dynamic> json) {
    final department = (json['department'] as Map?)?.cast<String, dynamic>();
    final name = (json['name'] as String?) ?? '';
    final departmentName = (department?['name'] as String?) ?? '';

    return StudentProfile(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: name,
      studentNumber: (json['student_number'] as String?) ?? '',
      email: (json['email'] as String?) ?? '',
      phone: (json['phone'] as String?) ?? '',
      level: (json['level'] as num?)?.toInt() ?? 0,
      levelLabel: (json['level_label'] as String?) ?? '',
      departmentAr: departmentName,
      departmentEn: (department?['name_en'] as String?) ?? departmentName,
      photoUrl: json['photo_url'] as String?,
    );
  }
}

class AuthSession {
  const AuthSession({required this.token, required this.student});

  final String token;
  final StudentProfile student;

  factory AuthSession.fromJson(Map<String, dynamic> json) {
    final data =
        (json['data'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};
    final student =
        (data['student'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};

    return AuthSession(
      token: (data['token'] as String?) ?? '',
      student: StudentProfile.fromJson(student),
    );
  }
}

class DashboardStats {
  const DashboardStats({
    required this.gpa,
    required this.cumulativeGpa,
    required this.completedCredits,
    required this.totalCredits,
    required this.currentCredits,
    required this.progressPercent,
    required this.coursesCount,
    required this.unreadAnnouncements,
  });

  final double gpa;
  final double cumulativeGpa;
  final int completedCredits;
  final int totalCredits;
  final int currentCredits;
  final double progressPercent;
  final int coursesCount;
  final int unreadAnnouncements;

  double get progress => (progressPercent / 100).clamp(0.0, 1.0);

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      gpa: (json['gpa'] as num?)?.toDouble() ?? 0,
      cumulativeGpa: (json['cumulative_gpa'] as num?)?.toDouble() ?? 0,
      completedCredits: (json['completed_credits'] as num?)?.toInt() ?? 0,
      totalCredits: (json['total_credits'] as num?)?.toInt() ?? 0,
      currentCredits: (json['current_credits'] as num?)?.toInt() ?? 0,
      progressPercent: (json['progress_percent'] as num?)?.toDouble() ?? 0,
      coursesCount: (json['courses_count'] as num?)?.toInt() ?? 0,
      unreadAnnouncements: (json['unread_announcements'] as num?)?.toInt() ?? 0,
    );
  }
}

class DashboardData {
  const DashboardData({
    required this.student,
    required this.semester,
    required this.semesters,
    required this.stats,
    required this.todaySchedule,
    required this.announcements,
  });

  final StudentProfile student;
  final String semester;
  final List<String> semesters;
  final DashboardStats stats;
  final List<SessionModel> todaySchedule;
  final List<AnnouncementModel> announcements;

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    final data =
        (json['data'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};

    return DashboardData(
      student: StudentProfile.fromJson(
        (data['student'] as Map?)?.cast<String, dynamic>() ??
            const <String, dynamic>{},
      ),
      semester: (data['semester'] as String?) ?? '',
      semesters: _stringList(data['semesters']),
      stats: DashboardStats.fromJson(
        (data['stats'] as Map?)?.cast<String, dynamic>() ??
            const <String, dynamic>{},
      ),
      todaySchedule: _list(
        data['today_schedule'],
      ).map(SessionModel.fromJson).toList(growable: false),
      announcements: _list(
        data['announcements'],
      ).map(AnnouncementModel.fromJson).toList(growable: false),
    );
  }
}

class CoursesData {
  const CoursesData({
    required this.semester,
    required this.semesters,
    required this.courses,
    required this.rawEnrollments,
  });

  final String semester;
  final List<String> semesters;
  final List<CourseModel> courses;

  /// Raw `EnrollmentResource` maps, used for scores and results.
  final List<Map<String, dynamic>> rawEnrollments;

  factory CoursesData.fromJson(Map<String, dynamic> json) {
    final data =
        (json['data'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};
    final raw = _list(data['courses']);

    return CoursesData(
      semester: (data['semester'] as String?) ?? '',
      semesters: _stringList(data['semesters']),
      courses: raw.map(CourseModel.fromEnrollment).toList(growable: false),
      rawEnrollments: raw,
    );
  }
}

class ScheduleDay {
  const ScheduleDay({
    required this.dayOfWeek,
    required this.label,
    required this.isToday,
    required this.items,
  });

  /// Laravel day number (1 = Sunday … 7 = Saturday).
  final int dayOfWeek;
  final String label;
  final bool isToday;
  final List<SessionModel> items;

  int get weekday => SessionModel.weekdayFromApi(dayOfWeek);

  factory ScheduleDay.fromJson(Map<String, dynamic> json) {
    return ScheduleDay(
      dayOfWeek: (json['day_of_week'] as num?)?.toInt() ?? 7,
      label: (json['label'] as String?) ?? '',
      isToday: (json['is_today'] as bool?) ?? false,
      items: _list(
        json['items'],
      ).map(SessionModel.fromJson).toList(growable: false),
    );
  }
}

class ScheduleData {
  const ScheduleData({required this.semester, required this.days});

  final String semester;
  final List<ScheduleDay> days;

  factory ScheduleData.fromJson(Map<String, dynamic> json) {
    final data =
        (json['data'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};

    return ScheduleData(
      semester: (data['semester'] as String?) ?? '',
      days: _list(
        data['days'],
      ).map(ScheduleDay.fromJson).toList(growable: false),
    );
  }
}

class SemesterGradeGroup {
  const SemesterGradeGroup({
    required this.semester,
    required this.credits,
    required this.gpa,
    required this.cumulativeGpa,
    required this.grades,
  });

  final String semester;
  final int credits;
  final double gpa;
  final double cumulativeGpa;
  final List<GradeModel> grades;

  factory SemesterGradeGroup.fromJson(
    Map<String, dynamic> json, {
    required int index,
  }) {
    return SemesterGradeGroup(
      semester: (json['semester'] as String?) ?? '',
      credits: (json['credits'] as num?)?.toInt() ?? 0,
      gpa: (json['gpa'] as num?)?.toDouble() ?? 0,
      cumulativeGpa: (json['cumulative_gpa'] as num?)?.toDouble() ?? 0,
      grades: _list(json['courses'])
          .map((item) => GradeModel.fromEnrollment(item, semesterIndex: index))
          .toList(growable: false),
    );
  }
}

class GradesData {
  const GradesData({
    required this.cumulativeGpa,
    required this.credits,
    required this.semesters,
  });

  final double cumulativeGpa;
  final int credits;
  final List<SemesterGradeGroup> semesters;

  factory GradesData.fromJson(Map<String, dynamic> json) {
    final data =
        (json['data'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};
    final cumulative =
        (data['cumulative'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};
    final rawSemesters = _list(data['semesters']);

    return GradesData(
      cumulativeGpa: (cumulative['gpa'] as num?)?.toDouble() ?? 0,
      credits: (cumulative['credits'] as num?)?.toInt() ?? 0,
      semesters: <SemesterGradeGroup>[
        for (var index = 0; index < rawSemesters.length; index++)
          SemesterGradeGroup.fromJson(rawSemesters[index], index: index),
      ],
    );
  }
}

class AnnouncementsPage {
  const AnnouncementsPage({required this.items, required this.total});

  final List<AnnouncementModel> items;
  final int total;

  factory AnnouncementsPage.fromJson(Map<String, dynamic> json) {
    final meta =
        (json['meta'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};

    return AnnouncementsPage(
      items: _list(
        json['data'],
      ).map(AnnouncementModel.fromJson).toList(growable: false),
      total: (meta['total'] as num?)?.toInt() ?? 0,
    );
  }
}

List<Map<String, dynamic>> _list(Object? value) {
  if (value is! List) {
    return const <Map<String, dynamic>>[];
  }
  return value
      .whereType<Map>()
      .map((item) => item.cast<String, dynamic>())
      .toList(growable: false);
}

List<String> _stringList(Object? value) {
  if (value is! List) {
    return const <String>[];
  }
  return value.map((item) => '$item').toList(growable: false);
}
