enum SessionType { lecture, lab }

/// A single class in the weekly schedule, enriched with its course and teacher.
class SessionModel {
  const SessionModel({
    required this.courseCode,
    required this.courseNameAr,
    required this.courseNameEn,
    required this.teacherNameAr,
    required this.teacherNameEn,
    required this.weekday,
    required this.startTime,
    required this.endTime,
    required this.room,
    required this.type,
  });

  final String courseCode;
  final String courseNameAr;
  final String courseNameEn;
  final String teacherNameAr;
  final String teacherNameEn;

  /// `DateTime.sunday` – `DateTime.saturday`.
  final int weekday;
  final String startTime;
  final String endTime;
  final String room;
  final SessionType type;

  String courseName(String languageCode) =>
      languageCode == 'ar' ? courseNameAr : courseNameEn;

  String teacherName(String languageCode) =>
      languageCode == 'ar' ? teacherNameAr : teacherNameEn;

  /// Maps Laravel's `day_of_week` (1 = Sunday … 7 = Saturday) to Dart's
  /// `DateTime` weekday constants (Sunday = 7 … Saturday = 6).
  static int weekdayFromApi(int dayOfWeek) {
    const map = <int, int>{
      1: DateTime.sunday,
      2: DateTime.monday,
      3: DateTime.tuesday,
      4: DateTime.wednesday,
      5: DateTime.thursday,
      6: DateTime.friday,
      7: DateTime.saturday,
    };
    return map[dayOfWeek] ?? DateTime.saturday;
  }

  factory SessionModel.fromJson(Map<String, dynamic> json) {
    final course =
        (json['course'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};
    final teacher = (json['teacher'] as Map?)?.cast<String, dynamic>();
    final room = (json['room'] as Map?)?.cast<String, dynamic>();
    final section = (json['section'] as Map?)?.cast<String, dynamic>();
    final courseName = (course['name'] as String?) ?? '';

    final roomName =
        (room?['name'] as String?) ??
        (room?['code'] as String?) ??
        (section?['name'] as String?) ??
        '';

    return SessionModel(
      courseCode: (course['code'] as String?) ?? '',
      courseNameAr: courseName,
      courseNameEn: (course['name_en'] as String?) ?? courseName,
      teacherNameAr: (teacher?['name'] as String?) ?? '',
      teacherNameEn:
          (teacher?['name_en'] as String?) ??
          (teacher?['name'] as String?) ??
          '',
      weekday: weekdayFromApi((json['day_of_week'] as num?)?.toInt() ?? 7),
      startTime:
          (json['start_label'] as String?) ??
          (json['start_time'] as String?) ??
          '',
      endTime:
          (json['end_label'] as String?) ?? (json['end_time'] as String?) ?? '',
      room: roomName,
      type: (json['type'] as String?) == 'lab'
          ? SessionType.lab
          : SessionType.lecture,
    );
  }
}
