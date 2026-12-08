import 'package:flutter/material.dart';

import '../core/app_theme.dart';

/// A course the student is enrolled in for the selected semester.
class CourseModel {
  const CourseModel({
    this.id,
    required this.code,
    required this.nameAr,
    required this.nameEn,
    required this.doctorNameAr,
    required this.doctorNameEn,
    required this.creditHours,
    this.lectureCount = 0,
    this.progress,
    this.color = AppTheme.blue,
    this.fullFileName = '',
    this.fullFileSize = '',
    this.sectionName = '',
    this.semester = '',
  });

  final int? id;
  final String code;
  final String nameAr;
  final String nameEn;
  final String doctorNameAr;
  final String doctorNameEn;
  final int creditHours;
  final int lectureCount;

  /// `null` while per-course progress is hidden.
  final double? progress;
  final Color color;

  final String fullFileName;
  final String fullFileSize;

  final String sectionName;
  final String semester;

  String name(String languageCode) => languageCode == 'ar' ? nameAr : nameEn;

  String doctorName(String languageCode) =>
      languageCode == 'ar' ? doctorNameAr : doctorNameEn;

  CourseModel copyWith({
    int? lectureCount,
    double? progress,
    String? fullFileName,
    String? fullFileSize,
  }) {
    return CourseModel(
      id: id,
      code: code,
      nameAr: nameAr,
      nameEn: nameEn,
      doctorNameAr: doctorNameAr,
      doctorNameEn: doctorNameEn,
      creditHours: creditHours,
      lectureCount: lectureCount ?? this.lectureCount,
      progress: progress ?? this.progress,
      color: color,
      fullFileName: fullFileName ?? this.fullFileName,
      fullFileSize: fullFileSize ?? this.fullFileSize,
      sectionName: sectionName,
      semester: semester,
    );
  }

  /// Builds a course from an API `EnrollmentResource`.
  factory CourseModel.fromEnrollment(Map<String, dynamic> json) {
    final course =
        (json['course'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};
    final teacher = (json['teacher'] as Map?)?.cast<String, dynamic>();
    final section = (json['section'] as Map?)?.cast<String, dynamic>();
    final code = (course['code'] as String?) ?? '';
    final name = (course['name'] as String?) ?? '';

    return CourseModel(
      id: (course['id'] as num?)?.toInt(),
      code: code,
      nameAr: name,
      nameEn: (course['name_en'] as String?) ?? name,
      doctorNameAr: (teacher?['name'] as String?) ?? '',
      doctorNameEn:
          (teacher?['name_en'] as String?) ??
          (teacher?['name'] as String?) ??
          '',
      creditHours: (course['credits'] as num?)?.toInt() ?? 0,
      color: colorForCode(code),
      sectionName: (section?['display_name'] as String?) ?? '',
      semester: (json['semester'] as String?) ?? '',
    );
  }

  static const List<Color> _palette = <Color>[
    AppTheme.blue,
    AppTheme.red,
    AppTheme.orange,
    AppTheme.teal,
    AppTheme.purple,
    AppTheme.navy,
    AppTheme.green,
  ];

  /// Stable colour per course so the list does not flicker between refreshes.
  static Color colorForCode(String code) {
    if (code.isEmpty) {
      return AppTheme.blue;
    }
    var hash = 0;
    for (final unit in code.codeUnits) {
      hash = (hash * 31 + unit) & 0x7fffffff;
    }
    return _palette[hash % _palette.length];
  }
}
