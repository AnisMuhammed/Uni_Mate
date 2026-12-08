enum AnnouncementType { postponedLecture, upcomingExam, holiday, fees }

class AnnouncementModel {
  const AnnouncementModel({
    required this.id,
    required this.priority,
    required this.type,
    required this.titleAr,
    required this.titleEn,
    required this.bodyAr,
    required this.bodyEn,
    required this.senderAr,
    required this.senderEn,
    required this.time,
    this.isNew = false,
  });

  final int id;

  /// `normal`, `important` or `urgent`.
  final String priority;
  final AnnouncementType type;
  final String titleAr;
  final String titleEn;
  final String bodyAr;
  final String bodyEn;
  final String senderAr;
  final String senderEn;
  final DateTime time;
  final bool isNew;

  String title(String languageCode) => languageCode == 'ar' ? titleAr : titleEn;

  String body(String languageCode) => languageCode == 'ar' ? bodyAr : bodyEn;

  String sender(String languageCode) =>
      languageCode == 'ar' ? senderAr : senderEn;

  String priorityLabel(String languageCode) {
    return switch (priority) {
      'urgent' => languageCode == 'ar' ? 'عاجل' : 'Urgent',
      'important' => languageCode == 'ar' ? 'مهم' : 'Important',
      _ => languageCode == 'ar' ? 'عادي' : 'Normal',
    };
  }

  static AnnouncementType typeFromPriority(String priority) {
    return switch (priority) {
      'urgent' => AnnouncementType.upcomingExam,
      'important' => AnnouncementType.postponedLecture,
      _ => AnnouncementType.holiday,
    };
  }

  factory AnnouncementModel.fromJson(Map<String, dynamic> json) {
    final priority = (json['priority'] as String?) ?? 'normal';
    final department = (json['department'] as Map?)?.cast<String, dynamic>();
    final departmentName = (department?['name'] as String?) ?? '';
    final publishedAt = DateTime.tryParse(
      (json['published_at'] as String?) ?? '',
    );

    return AnnouncementModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      priority: priority,
      type: typeFromPriority(priority),
      titleAr: (json['title'] as String?) ?? '',
      titleEn:
          (json['title_en'] as String?) ?? (json['title'] as String?) ?? '',
      bodyAr: (json['body'] as String?) ?? '',
      bodyEn: (json['body_en'] as String?) ?? (json['body'] as String?) ?? '',
      senderAr: departmentName.isNotEmpty ? departmentName : 'إدارة الجامعة',
      senderEn: departmentName.isNotEmpty
          ? departmentName
          : 'University Administration',
      time: publishedAt ?? DateTime.now(),
      isNew: !((json['is_read'] as bool?) ?? false),
    );
  }

  AnnouncementModel copyWith({bool? isNew}) {
    return AnnouncementModel(
      id: id,
      priority: priority,
      type: type,
      titleAr: titleAr,
      titleEn: titleEn,
      bodyAr: bodyAr,
      bodyEn: bodyEn,
      senderAr: senderAr,
      senderEn: senderEn,
      time: time,
      isNew: isNew ?? this.isNew,
    );
  }
}
