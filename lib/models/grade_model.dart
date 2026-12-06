class GradeModel {
  const GradeModel({
    required this.courseCode,
    required this.nameAr,
    required this.nameEn,
    required this.hours,
    required this.letterGrade,
    required this.score,
    required this.semester,
  });

  final String courseCode;
  final String nameAr;
  final String nameEn;
  final int hours;
  final String letterGrade;
  final int score;

  /// 0 = first, 1 = second, 2 = summer.
  final int semester;

  String name(String languageCode) => languageCode == 'ar' ? nameAr : nameEn;
}
