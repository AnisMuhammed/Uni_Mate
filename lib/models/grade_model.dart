class GradeModel {
  const GradeModel({
    required this.courseCode,
    required this.nameAr,
    required this.nameEn,
    required this.hours,
    required this.letterGrade,
    required this.score,
    required this.semester,
    this.isGraded = true,
  });

  final String courseCode;
  final String nameAr;
  final String nameEn;
  final int hours;
  final String letterGrade;
  final int score;

  /// 0 = first, 1 = second, 2 = summer.
  final int semester;

  final bool isGraded;

  String name(String languageCode) => languageCode == 'ar' ? nameAr : nameEn;

  /// Builds a grade row from an API `EnrollmentResource`.
  factory GradeModel.fromEnrollment(
    Map<String, dynamic> json, {
    required int semesterIndex,
  }) {
    final course =
        (json['course'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};
    final name = (course['name'] as String?) ?? '';
    final total = (json['scores'] is Map)
        ? ((json['scores'] as Map)['total'] as num?)?.toInt()
        : null;
    final graded = (json['is_graded'] as bool?) ?? false;

    return GradeModel(
      courseCode: (course['code'] as String?) ?? '',
      nameAr: name,
      nameEn: (course['name_en'] as String?) ?? name,
      hours: (course['credits'] as num?)?.toInt() ?? 0,
      letterGrade: (json['letter_grade'] as String?) ?? '—',
      score: total ?? 0,
      semester: semesterIndex,
      isGraded: graded,
    );
  }
}
