enum AnnouncementType { postponedLecture, upcomingExam, holiday, fees }

class AnnouncementModel {
  const AnnouncementModel({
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
}
