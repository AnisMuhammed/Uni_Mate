import '../core/app_theme.dart';
import '../models/announcement_model.dart';
import '../models/course_model.dart';
import '../models/grade_model.dart';
import '../models/lecture_model.dart';
import '../models/result_model.dart';
import '../models/session_model.dart';

/// Central in-memory data source for the demo app.
///
/// Everything the screens render comes from here so counts, names and dates
/// never drift apart between screens.
class AppData {
  AppData._();

  static final DateTime _now = DateTime.now();

  static DateTime _daysAgo(int days, int hour, int minute) {
    final date = _now.subtract(Duration(days: days));
    return DateTime(date.year, date.month, date.day, hour, minute);
  }

  // ---------------------------------------------------------------------------
  // Student
  // ---------------------------------------------------------------------------
  static const String studentNameAr = 'أنيس محمد';
  static const String studentNameEn = 'Anis Mohammed';
  static const String studentMajorAr = 'تقنية المعلومات';
  static const String studentMajorEn = 'Information Technology';
  static const String studentNumber = '2024001';
  static const int studentLevel = 4;
  static const double gpa = 3.72;
  static const int completedHours = 96;
  static const int alerts = 12;
  static const double overallProgress = 0.75;

  static String studentName(String languageCode) =>
      languageCode == 'ar' ? studentNameAr : studentNameEn;

  static String studentMajor(String languageCode) =>
      languageCode == 'ar' ? studentMajorAr : studentMajorEn;

  static String studentInitial(String languageCode) {
    final name = studentName(languageCode).trim();
    return name.isEmpty ? '?' : name.substring(0, 1);
  }

  // ---------------------------------------------------------------------------
  // Courses
  // ---------------------------------------------------------------------------
  static const List<CourseModel> courses = <CourseModel>[
    CourseModel(
      code: 'IT 301',
      nameAr: 'تطوير الويب',
      nameEn: 'Web Development',
      doctorNameAr: 'د. أحمد سليمان',
      doctorNameEn: 'Dr. Ahmed Sulaiman',
      creditHours: 3,
      lectureCount: 5,
      progress: 0.75,
      color: AppTheme.blue,
      fullFileName: 'Web_Development_Full.pdf',
      fullFileSize: '14 MB',
    ),
    CourseModel(
      code: 'IT 310',
      nameAr: 'قواعد البيانات',
      nameEn: 'Database Management',
      doctorNameAr: 'د. بديع',
      doctorNameEn: 'Dr. Badi',
      creditHours: 4,
      lectureCount: 6,
      progress: 0.55,
      color: AppTheme.red,
      fullFileName: 'Database_Management_Full.pdf',
      fullFileSize: '18 MB',
    ),
    CourseModel(
      code: 'IT 305',
      nameAr: 'شبكات الحاسوب',
      nameEn: 'Computer Networks',
      doctorNameAr: 'د. محمد',
      doctorNameEn: 'Dr. Mohammed',
      creditHours: 3,
      lectureCount: 5,
      progress: 0.68,
      color: AppTheme.orange,
      fullFileName: 'Computer_Networks_Full.pdf',
      fullFileSize: '16 MB',
    ),
    CourseModel(
      code: 'IT 330',
      nameAr: 'هندسة البرمجيات',
      nameEn: 'Software Engineering',
      doctorNameAr: 'د. سارة العتيبي',
      doctorNameEn: 'Dr. Sara Al-Otaibi',
      creditHours: 3,
      lectureCount: 5,
      progress: 0.60,
      color: AppTheme.teal,
      fullFileName: 'Software_Engineering_Full.pdf',
      fullFileSize: '12 MB',
    ),
    CourseModel(
      code: 'IT 320',
      nameAr: 'نظم التشغيل',
      nameEn: 'Operating Systems',
      doctorNameAr: 'د. خالد الحربي',
      doctorNameEn: 'Dr. Khalid Al-Harbi',
      creditHours: 3,
      lectureCount: 4,
      progress: 0.48,
      color: AppTheme.purple,
      fullFileName: 'Operating_Systems_Full.pdf',
      fullFileSize: '11 MB',
    ),
    CourseModel(
      code: 'IT 411',
      nameAr: 'أمن المعلومات',
      nameEn: 'Information Security',
      doctorNameAr: 'د. نورة القحطاني',
      doctorNameEn: 'Dr. Noura Al-Qahtani',
      creditHours: 3,
      lectureCount: 4,
      progress: 0.40,
      color: AppTheme.navy,
      fullFileName: 'Information_Security_Full.pdf',
      fullFileSize: '10 MB',
    ),
  ];

  static List<CourseModel> get homeCourses => <CourseModel>[
    for (final code in <String>[
      'IT 301',
      'IT 305',
      'IT 310',
      'IT 330',
      'IT 320',
      'IT 411',
    ])
      courseByCode(code),
  ];

  static CourseModel courseByCode(String code) =>
      courses.firstWhere((course) => course.code == code);

  // ---------------------------------------------------------------------------
  // Course lecture files
  // ---------------------------------------------------------------------------
  static const List<LectureModel> lectures = <LectureModel>[
    // IT 301 - Web Development
    LectureModel(
      courseCode: 'IT 301',
      number: 1,
      titleAr: 'مقدمة في تطوير الويب',
      titleEn: 'Introduction to Web Development',
      size: '2.4 MB',
    ),
    LectureModel(
      courseCode: 'IT 301',
      number: 2,
      titleAr: 'أساسيات HTML',
      titleEn: 'HTML Fundamentals',
      size: '3.1 MB',
    ),
    LectureModel(
      courseCode: 'IT 301',
      number: 3,
      titleAr: 'تنسيق الصفحات بـ CSS',
      titleEn: 'Styling Pages with CSS',
      size: '4.2 MB',
    ),
    LectureModel(
      courseCode: 'IT 301',
      number: 4,
      titleAr: 'البرمجة بلغة JavaScript',
      titleEn: 'Programming with JavaScript',
      size: '3.8 MB',
    ),
    LectureModel(
      courseCode: 'IT 301',
      number: 5,
      titleAr: 'مشروع نهائي',
      titleEn: 'Final Project',
      size: '2.9 MB',
    ),
    // IT 310 - Database Management
    LectureModel(
      courseCode: 'IT 310',
      number: 1,
      titleAr: 'مقدمة قواعد البيانات',
      titleEn: 'Introduction to Databases',
      size: '3.0 MB',
    ),
    LectureModel(
      courseCode: 'IT 310',
      number: 2,
      titleAr: 'نماذج البيانات',
      titleEn: 'Data Models',
      size: '2.7 MB',
    ),
    LectureModel(
      courseCode: 'IT 310',
      number: 3,
      titleAr: 'لغة SQL',
      titleEn: 'SQL Language',
      size: '4.5 MB',
    ),
    LectureModel(
      courseCode: 'IT 310',
      number: 4,
      titleAr: 'الاستعلامات المتقدمة',
      titleEn: 'Advanced Queries',
      size: '3.9 MB',
    ),
    LectureModel(
      courseCode: 'IT 310',
      number: 5,
      titleAr: 'التطبيع',
      titleEn: 'Normalization',
      size: '3.2 MB',
    ),
    LectureModel(
      courseCode: 'IT 310',
      number: 6,
      titleAr: 'مشروع قواعد البيانات',
      titleEn: 'Database Project',
      size: '2.6 MB',
    ),
    // IT 305 - Computer Networks
    LectureModel(
      courseCode: 'IT 305',
      number: 1,
      titleAr: 'مقدمة شبكات الحاسوب',
      titleEn: 'Introduction to Computer Networks',
      size: '2.8 MB',
    ),
    LectureModel(
      courseCode: 'IT 305',
      number: 2,
      titleAr: 'نموذج OSI',
      titleEn: 'The OSI Model',
      size: '3.4 MB',
    ),
    LectureModel(
      courseCode: 'IT 305',
      number: 3,
      titleAr: 'بروتوكولات TCP/IP',
      titleEn: 'TCP/IP Protocols',
      size: '4.1 MB',
    ),
    LectureModel(
      courseCode: 'IT 305',
      number: 4,
      titleAr: 'العنونة والتوجيه',
      titleEn: 'Addressing and Routing',
      size: '3.7 MB',
    ),
    LectureModel(
      courseCode: 'IT 305',
      number: 5,
      titleAr: 'أمن الشبكات',
      titleEn: 'Network Security',
      size: '3.0 MB',
    ),
    // IT 330 - Software Engineering
    LectureModel(
      courseCode: 'IT 330',
      number: 1,
      titleAr: 'مقدمة هندسة البرمجيات',
      titleEn: 'Introduction to Software Engineering',
      size: '2.5 MB',
    ),
    LectureModel(
      courseCode: 'IT 330',
      number: 2,
      titleAr: 'دورة حياة البرمجيات',
      titleEn: 'Software Life Cycle',
      size: '3.2 MB',
    ),
    LectureModel(
      courseCode: 'IT 330',
      number: 3,
      titleAr: 'متطلبات النظام',
      titleEn: 'System Requirements',
      size: '3.6 MB',
    ),
    LectureModel(
      courseCode: 'IT 330',
      number: 4,
      titleAr: 'التصميم المعماري',
      titleEn: 'Architectural Design',
      size: '4.0 MB',
    ),
    LectureModel(
      courseCode: 'IT 330',
      number: 5,
      titleAr: 'الاختبار والجودة',
      titleEn: 'Testing and Quality',
      size: '3.1 MB',
    ),
    // IT 320 - Operating Systems
    LectureModel(
      courseCode: 'IT 320',
      number: 1,
      titleAr: 'مقدمة نظم التشغيل',
      titleEn: 'Introduction to Operating Systems',
      size: '2.9 MB',
    ),
    LectureModel(
      courseCode: 'IT 320',
      number: 2,
      titleAr: 'إدارة العمليات',
      titleEn: 'Process Management',
      size: '3.5 MB',
    ),
    LectureModel(
      courseCode: 'IT 320',
      number: 3,
      titleAr: 'إدارة الذاكرة',
      titleEn: 'Memory Management',
      size: '3.8 MB',
    ),
    LectureModel(
      courseCode: 'IT 320',
      number: 4,
      titleAr: 'أنظمة الملفات',
      titleEn: 'File Systems',
      size: '3.3 MB',
    ),
    // IT 411 - Information Security
    LectureModel(
      courseCode: 'IT 411',
      number: 1,
      titleAr: 'مقدمة أمن المعلومات',
      titleEn: 'Introduction to Information Security',
      size: '2.6 MB',
    ),
    LectureModel(
      courseCode: 'IT 411',
      number: 2,
      titleAr: 'التشفير',
      titleEn: 'Cryptography',
      size: '3.9 MB',
    ),
    LectureModel(
      courseCode: 'IT 411',
      number: 3,
      titleAr: 'أمن الشبكات',
      titleEn: 'Network Security',
      size: '3.4 MB',
    ),
    LectureModel(
      courseCode: 'IT 411',
      number: 4,
      titleAr: 'إدارة المخاطر',
      titleEn: 'Risk Management',
      size: '3.0 MB',
    ),
  ];

  static List<LectureModel> lecturesForCourse(String courseCode) => lectures
      .where((lecture) => lecture.courseCode == courseCode)
      .toList(growable: false);

  // ---------------------------------------------------------------------------
  // Weekly schedule
  // ---------------------------------------------------------------------------
  static const List<SessionModel> sessions = <SessionModel>[
    // Saturday
    SessionModel(
      courseCode: 'IT 301',
      weekday: DateTime.saturday,
      startTime: '09:00',
      endTime: '10:30',
      room: '302',
      type: SessionType.lecture,
    ),
    SessionModel(
      courseCode: 'IT 310',
      weekday: DateTime.saturday,
      startTime: '11:00',
      endTime: '13:00',
      room: '204',
      type: SessionType.lab,
    ),
    SessionModel(
      courseCode: 'IT 305',
      weekday: DateTime.saturday,
      startTime: '13:30',
      endTime: '15:00',
      room: '105',
      type: SessionType.lecture,
    ),
    // Sunday
    SessionModel(
      courseCode: 'IT 330',
      weekday: DateTime.sunday,
      startTime: '09:00',
      endTime: '10:30',
      room: '201',
      type: SessionType.lecture,
    ),
    SessionModel(
      courseCode: 'IT 320',
      weekday: DateTime.sunday,
      startTime: '11:00',
      endTime: '12:30',
      room: '203',
      type: SessionType.lecture,
    ),
    // Monday
    SessionModel(
      courseCode: 'IT 301',
      weekday: DateTime.monday,
      startTime: '09:00',
      endTime: '10:30',
      room: '101',
      type: SessionType.lab,
    ),
    SessionModel(
      courseCode: 'IT 411',
      weekday: DateTime.monday,
      startTime: '11:00',
      endTime: '12:30',
      room: '205',
      type: SessionType.lecture,
    ),
    SessionModel(
      courseCode: 'IT 310',
      weekday: DateTime.monday,
      startTime: '13:00',
      endTime: '14:30',
      room: '204',
      type: SessionType.lecture,
    ),
    // Tuesday
    SessionModel(
      courseCode: 'IT 305',
      weekday: DateTime.tuesday,
      startTime: '09:00',
      endTime: '10:30',
      room: '105',
      type: SessionType.lab,
    ),
    SessionModel(
      courseCode: 'IT 330',
      weekday: DateTime.tuesday,
      startTime: '11:00',
      endTime: '12:30',
      room: '202',
      type: SessionType.lab,
    ),
    // Wednesday
    SessionModel(
      courseCode: 'IT 320',
      weekday: DateTime.wednesday,
      startTime: '09:00',
      endTime: '10:30',
      room: '203',
      type: SessionType.lab,
    ),
    SessionModel(
      courseCode: 'IT 411',
      weekday: DateTime.wednesday,
      startTime: '11:00',
      endTime: '12:30',
      room: '205',
      type: SessionType.lab,
    ),
    SessionModel(
      courseCode: 'IT 310',
      weekday: DateTime.wednesday,
      startTime: '13:00',
      endTime: '14:30',
      room: '204',
      type: SessionType.lab,
    ),
    // Thursday
    SessionModel(
      courseCode: 'IT 301',
      weekday: DateTime.thursday,
      startTime: '09:00',
      endTime: '10:30',
      room: '302',
      type: SessionType.lecture,
    ),
    SessionModel(
      courseCode: 'IT 305',
      weekday: DateTime.thursday,
      startTime: '11:00',
      endTime: '12:30',
      room: '105',
      type: SessionType.lecture,
    ),
  ];

  static List<SessionModel> sessionsForWeekday(int weekday) => sessions
      .where((session) => session.weekday == weekday)
      .toList(growable: false);

  static bool hasSessions(int weekday) =>
      sessions.any((session) => session.weekday == weekday);

  /// The six-day study week (Saturday → Thursday) for the given week offset.
  static List<DateTime> weekDays(int weekOffset) {
    final now = DateTime.now();
    final daysSinceSaturday = (now.weekday - DateTime.saturday + 7) % 7;
    final saturday = now
        .subtract(Duration(days: daysSinceSaturday))
        .add(Duration(days: weekOffset * 7));
    return List<DateTime>.generate(
      6,
      (index) => DateTime(saturday.year, saturday.month, saturday.day + index),
    );
  }

  // ---------------------------------------------------------------------------
  // Announcements
  // ---------------------------------------------------------------------------
  static final List<AnnouncementModel> announcements = <AnnouncementModel>[
    AnnouncementModel(
      type: AnnouncementType.postponedLecture,
      titleAr: 'تأجيل محاضرة قواعد البيانات',
      titleEn: 'Database lecture postponed',
      bodyAr:
          'نظراً لظروف طارئة، سيتم تأجيل محاضرة قواعد البيانات المقررة اليوم إلى يوم الخميس القادم في نفس الموعد.',
      bodyEn:
          'Due to unforeseen circumstances, today\'s Database lecture has been postponed to next Thursday at the same time.',
      senderAr: 'د. بديع – كلية تقنية المعلومات',
      senderEn: 'Dr. Badi – IT Faculty',
      time: _daysAgo(0, 9, 30),
      isNew: true,
    ),
    AnnouncementModel(
      type: AnnouncementType.upcomingExam,
      titleAr: 'موعد اختبار قواعد البيانات النصفي',
      titleEn: 'Database midterm exam date',
      bodyAr:
          'يعقد الاختبار يوم الأحد 6 ديسمبر الساعة 10:00 صباحاً في معمل 204. يرجى الحضور قبل الموعد بـ 15 دقيقة.',
      bodyEn:
          'The exam will be held on Sunday, December 6 at 10:00 AM in Lab 204. Please arrive 15 minutes early.',
      senderAr: 'د. بديع – كلية تقنية المعلومات',
      senderEn: 'Dr. Badi – IT Faculty',
      time: _daysAgo(0, 8, 10),
      isNew: true,
    ),
    AnnouncementModel(
      type: AnnouncementType.fees,
      titleAr: 'آخر موعد لسداد رسوم الفصل القادم',
      titleEn: 'Last day to pay next semester fees',
      bodyAr:
          'آخر موعد لسداد الرسوم الدراسية يوم الخميس 10 ديسمبر 2026. يرجى السداد عبر الشؤون المالية لتجنب الغرامات.',
      bodyEn:
          'The last day to pay tuition fees is Thursday, December 10, 2026. Please pay through the Financial Affairs office to avoid penalties.',
      senderAr: 'الشؤون المالية',
      senderEn: 'Financial Affairs',
      time: _daysAgo(1, 14, 15),
      isNew: true,
    ),
    AnnouncementModel(
      type: AnnouncementType.holiday,
      titleAr: 'إجازة اليوم الوطني',
      titleEn: 'National Day holiday',
      bodyAr:
          'تعلن الجامعة أن يوم الأحد القادم إجازة رسمية بمناسبة اليوم الوطني، وتستأنف الدراسة يوم الاثنين.',
      bodyEn:
          'The university announces that next Sunday is an official holiday for National Day. Classes resume on Monday.',
      senderAr: 'عمادة شؤون الطلاب',
      senderEn: 'Deanship of Student Affairs',
      time: _daysAgo(3, 10, 0),
    ),
  ];

  static int get newAnnouncementsCount =>
      announcements.where((announcement) => announcement.isNew).length;

  static List<AnnouncementModel> announcementsForType(AnnouncementType? type) {
    if (type == null) {
      return announcements;
    }
    return announcements
        .where((announcement) => announcement.type == type)
        .toList(growable: false);
  }

  // ---------------------------------------------------------------------------
  // Grades
  // ---------------------------------------------------------------------------
  static const List<GradeModel> grades = <GradeModel>[
    GradeModel(
      courseCode: 'IT 301',
      nameAr: 'تطوير الويب',
      nameEn: 'Web Development',
      hours: 3,
      letterGrade: 'A+',
      score: 98,
      semester: 0,
    ),
    GradeModel(
      courseCode: 'IT 305',
      nameAr: 'شبكات الحاسوب',
      nameEn: 'Computer Networks',
      hours: 3,
      letterGrade: 'A',
      score: 92,
      semester: 0,
    ),
    GradeModel(
      courseCode: 'IT 310',
      nameAr: 'قواعد البيانات',
      nameEn: 'Database Management',
      hours: 4,
      letterGrade: 'B+',
      score: 88,
      semester: 0,
    ),
    GradeModel(
      courseCode: 'IT 210',
      nameAr: 'هياكل البيانات',
      nameEn: 'Data Structures',
      hours: 3,
      letterGrade: 'A',
      score: 94,
      semester: 1,
    ),
    GradeModel(
      courseCode: 'IT 220',
      nameAr: 'الرياضيات المتقطعة',
      nameEn: 'Discrete Mathematics',
      hours: 3,
      letterGrade: 'B+',
      score: 87,
      semester: 1,
    ),
    GradeModel(
      courseCode: 'IT 230',
      nameAr: 'البرمجة الكائنية',
      nameEn: 'Object-Oriented Programming',
      hours: 4,
      letterGrade: 'A-',
      score: 91,
      semester: 1,
    ),
    GradeModel(
      courseCode: 'IT 240',
      nameAr: 'قواعد البيانات 1',
      nameEn: 'Databases I',
      hours: 3,
      letterGrade: 'A',
      score: 95,
      semester: 1,
    ),
    GradeModel(
      courseCode: 'IT 350',
      nameAr: 'تطبيقات الجوال',
      nameEn: 'Mobile Applications',
      hours: 3,
      letterGrade: 'A',
      score: 96,
      semester: 2,
    ),
    GradeModel(
      courseCode: 'IT 360',
      nameAr: 'الحوسبة السحابية',
      nameEn: 'Cloud Computing',
      hours: 3,
      letterGrade: 'B+',
      score: 89,
      semester: 2,
    ),
  ];

  static List<GradeModel> gradesForSemester(int semester) => grades
      .where((grade) => grade.semester == semester)
      .toList(growable: false);

  static int hoursForSemester(int semester) => gradesForSemester(
    semester,
  ).fold<int>(0, (total, grade) => total + grade.hours);

  // ---------------------------------------------------------------------------
  // Midterm / practical results
  // ---------------------------------------------------------------------------
  static const List<ResultModel> results = <ResultModel>[
    ResultModel(courseCode: 'IT 301', midterm: 18, practical: 19),
    ResultModel(courseCode: 'IT 305', midterm: 17, practical: 18),
    ResultModel(courseCode: 'IT 310', midterm: 16, practical: 17),
  ];

  static ResultModel? resultForCourse(String courseCode) {
    for (final result in results) {
      if (result.courseCode == courseCode) {
        return result;
      }
    }
    return null;
  }
}
