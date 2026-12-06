import 'package:flutter/material.dart';

class CourseModel {
  const CourseModel({
    required this.code,
    required this.nameAr,
    required this.nameEn,
    required this.doctorNameAr,
    required this.doctorNameEn,
    required this.creditHours,
    required this.lectureCount,
    required this.progress,
    required this.color,
    required this.fullFileName,
    required this.fullFileSize,
  });

  final String code;
  final String nameAr;
  final String nameEn;
  final String doctorNameAr;
  final String doctorNameEn;
  final int creditHours;
  final int lectureCount;

  /// 0.0 → 1.0
  final double progress;
  final Color color;

  final String fullFileName;
  final String fullFileSize;

  String name(String languageCode) => languageCode == 'ar' ? nameAr : nameEn;

  String doctorName(String languageCode) =>
      languageCode == 'ar' ? doctorNameAr : doctorNameEn;
}
