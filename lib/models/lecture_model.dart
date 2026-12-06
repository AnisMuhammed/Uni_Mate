class LectureModel {
  const LectureModel({
    required this.courseCode,
    required this.number,
    required this.titleAr,
    required this.titleEn,
    required this.size,
  });

  final String courseCode;
  final int number;
  final String titleAr;
  final String titleEn;

  /// Example: `2.4 MB`.
  final String size;

  String title(String languageCode) => languageCode == 'ar' ? titleAr : titleEn;
}
