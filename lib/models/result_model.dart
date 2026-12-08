class ResultModel {
  const ResultModel({
    required this.courseCode,
    required this.nameAr,
    required this.nameEn,
    required this.coursework,
    required this.midterm,
    required this.finalScore,
  });

  final String courseCode;
  final String nameAr;
  final String nameEn;
  final int coursework;
  final int midterm;
  final int finalScore;

  static const int courseworkMax = 40;
  static const int midtermMax = 20;
  static const int finalMax = 40;

  String name(String languageCode) => languageCode == 'ar' ? nameAr : nameEn;

  factory ResultModel.fromEnrollment(Map<String, dynamic> json) {
    final course =
        (json['course'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};
    final scores =
        (json['scores'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};
    final name = (course['name'] as String?) ?? '';

    return ResultModel(
      courseCode: (course['code'] as String?) ?? '',
      nameAr: name,
      nameEn: (course['name_en'] as String?) ?? name,
      coursework: (scores['coursework'] as num?)?.toInt() ?? 0,
      midterm: (scores['midterm'] as num?)?.toInt() ?? 0,
      finalScore: (scores['final'] as num?)?.toInt() ?? 0,
    );
  }
}
