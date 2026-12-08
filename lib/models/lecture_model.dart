/// A downloadable lecture material (PDF) attached to a course.
class LectureModel {
  const LectureModel({
    required this.id,
    required this.courseCode,
    required this.number,
    required this.titleAr,
    required this.titleEn,
    required this.size,
    required this.fileName,
    required this.downloadPath,
  });

  final int id;
  final String courseCode;
  final int number;
  final String titleAr;
  final String titleEn;

  /// Example: `2.4 MB`.
  final String size;
  final String fileName;
  final String downloadPath;

  String title(String languageCode) => languageCode == 'ar' ? titleAr : titleEn;

  factory LectureModel.fromJson(
    Map<String, dynamic> json, {
    required int number,
    required String courseCode,
  }) {
    final title = (json['title'] as String?) ?? '';

    return LectureModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      courseCode: courseCode,
      number: number,
      titleAr: title,
      titleEn: (json['title_en'] as String?) ?? title,
      size: (json['human_size'] as String?) ?? '',
      fileName: (json['file_name'] as String?) ?? 'material.pdf',
      downloadPath: (json['download_path'] as String?) ?? '',
    );
  }
}
