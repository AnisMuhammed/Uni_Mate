import 'package:flutter/foundation.dart';

import '../core/app_theme.dart';
import '../models/announcement_model.dart';import '../models/api_models.dart';
import '../models/course_model.dart';
import '../models/grade_model.dart';
import '../models/lecture_model.dart';
import '../models/result_model.dart';
import '../models/session_model.dart';
import 'student_state.dart';

/// Central demo data used by widget tests and the golden previews.
///
/// The real screens read everything from [StudentState]; this file only
/// builds a populated state so previews never hit the network.
class AppData {
  AppData._();

  /// Fixed clock used by the golden previews so "today" and the relative
  /// announcement times never change from one run to the next.
  @visibleForTesting
  static DateTime? debugNow;

  static DateTime get _now => debugNow ?? DateTime.now();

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
  static const int alerts = 3;
  static const double overallProgress = 0.75;

  static String studentName(String languageCode) =>
      languageCode == 'ar' ? studentNameAr : studentNameEn;

  static String studentMajor(String languageCode) =>
      languageCode == 'ar' ? studentMajorAr : studentMajorEn;

  static String studentInitial(String languageCode) {
    final name = studentName(languageCode).trim();
    return name.isEmpty ? '?' : name.substring(0, 1);
  }

  static const StudentProfile profile = StudentProfile(
    id: 1,
    name: studentNameAr,
    studentNumber: studentNumber,
    email: 'student@university.edu',
    phone: '0500000000',
    level: studentLevel,
    levelLabel: 'المستوى الرابع',
    departmentAr: studentMajorAr,
    departmentEn: studentMajorEn,
  );

  // ---------------------------------------------------------------------------
  // Courses
  // ---------------------------------------------------------------------------
  static const List<CourseModel> courses = <CourseModel>[
    CourseModel(
      id: 1,
      code: 'IT 301',
      nameAr: 'تطوير الويب',
      nameEn: 'Web Development',
      doctorNameAr: 'د. أحمد سليمان',
      doctorNameEn: 'Dr. Ahmed Sulaiman',
      creditHours: 3,
      lectureCount: 5,
      color: AppTheme.blue,
      fullFileName: 'Web_Development_Full.pdf',
      fullFileSize: '14 MB',
      sectionName: 'شعبة أ',
      semester: 'الفصل الأول 2025/2026',
    ),
    CourseModel(
      id: 2,
      code: 'IT 310',
      nameAr: 'قواعد البيانات',
      nameEn: 'Database Management',
      doctorNameAr: 'د. بديع',
      doctorNameEn: 'Dr. Badi',
      creditHours: 4,
      lectureCount: 6,
      color: AppTheme.red,
      fullFileName: 'Database_Management_Full.pdf',
      fullFileSize: '18 MB',
      sectionName: 'شعبة أ',
      semester: 'الفصل الأول 2025/2026',
    ),
    CourseModel(
      id: 3,
      code: 'IT 305',
      nameAr: 'شبكات الحاسوب',
      nameEn: 'Computer Networks',
      doctorNameAr: 'د. محمد',
      doctorNameEn: 'Dr. Mohammed',
      creditHours: 3,
      lectureCount: 5,
      color: AppTheme.orange,
      fullFileName: 'Computer_Networks_Full.pdf',
      fullFileSize: '16 MB',
      sectionName: 'شعبة ب',
      semester: 'الفصل الأول 2025/2026',
    ),
    CourseModel(
      id: 4,
      code: 'IT 330',
      nameAr: 'هندسة البرمجيات',
      nameEn: 'Software Engineering',
      doctorNameAr: 'د. سارة العتيبي',
      doctorNameEn: 'Dr. Sara Al-Otaibi',
      creditHours: 3,
      lectureCount: 5,
      color: AppTheme.teal,
      fullFileName: 'Software_Engineering_Full.pdf',
      fullFileSize: '12 MB',
      sectionName: 'شعبة أ',
      semester: 'الفصل الأول 2025/2026',
    ),
    CourseModel(
      id: 5,
      code: 'IT 320',
      nameAr: 'نظم التشغيل',
      nameEn: 'Operating Systems',
      doctorNameAr: 'د. خالد الحربي',
      doctorNameEn: 'Dr. Khalid Al-Harbi',
      creditHours: 3,
      lectureCount: 4,
      color: AppTheme.purple,
      fullFileName: 'Operating_Systems_Full.pdf',
      fullFileSize: '11 MB',
      sectionName: 'شعبة ب',
      semester: 'الفصل الأول 2025/2026',
    ),
    CourseModel(
      id: 6,
      code: 'IT 411',
      nameAr: 'أمن المعلومات',
      nameEn: 'Information Security',
      doctorNameAr: 'د. نورة القحطاني',
      doctorNameEn: 'Dr. Noura Al-Qahtani',
      creditHours: 3,
      lectureCount: 4,
      color: AppTheme.navy,
      fullFileName: 'Information_Security_Full.pdf',
      fullFileSize: '10 MB',
      sectionName: 'شعبة أ',
      semester: 'الفصل الأول 2025/2026',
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

  static CourseModel? courseById(int? id) {
    for (final course in courses) {
      if (course.id == id) {
        return course;
      }
    }
    return null;
  }

  // ---------------------------------------------------------------------------
  // Course lecture files
  // ---------------------------------------------------------------------------
  static const List<LectureModel> lectures = <LectureModel>[
    LectureModel(
      id: 1,
      courseCode: 'IT 301',
      number: 1,
      titleAr: 'مقدمة في تطوير الويب',
      titleEn: 'Introduction to Web Development',
      size: '2.4 MB',
      fileName: 'web-01.pdf',
      downloadPath: '/materials/1/download',
    ),
    LectureModel(
      id: 2,
      courseCode: 'IT 301',
      number: 2,
      titleAr: 'أساسيات HTML',
      titleEn: 'HTML Fundamentals',
      size: '3.1 MB',
      fileName: 'web-02.pdf',
      downloadPath: '/materials/2/download',
    ),
    LectureModel(
      id: 3,
      courseCode: 'IT 301',
      number: 3,
      titleAr: 'تنسيق الصفحات بـ CSS',
      titleEn: 'Styling Pages with CSS',
      size: '4.2 MB',
      fileName: 'web-03.pdf',
      downloadPath: '/materials/3/download',
    ),
    LectureModel(
      id: 4,
      courseCode: 'IT 301',
      number: 4,
      titleAr: 'البرمجة بلغة JavaScript',
      titleEn: 'Programming with JavaScript',
      size: '3.8 MB',
      fileName: 'web-04.pdf',
      downloadPath: '/materials/4/download',
    ),
    LectureModel(
      id: 5,
      courseCode: 'IT 301',
      number: 5,
      titleAr: 'مشروع نهائي',
      titleEn: 'Final Project',
      size: '2.9 MB',
      fileName: 'web-05.pdf',
      downloadPath: '/materials/5/download',
    ),
    LectureModel(
      id: 6,
      courseCode: 'IT 310',
      number: 1,
      titleAr: 'مقدمة قواعد البيانات',
      titleEn: 'Introduction to Databases',
      size: '3.0 MB',
      fileName: 'db-01.pdf',
      downloadPath: '/materials/6/download',
    ),
    LectureModel(
      id: 7,
      courseCode: 'IT 310',
      number: 2,
      titleAr: 'نماذج البيانات',
      titleEn: 'Data Models',
      size: '2.7 MB',
      fileName: 'db-02.pdf',
      downloadPath: '/materials/7/download',
    ),
    LectureModel(
      id: 8,
      courseCode: 'IT 310',
      number: 3,
      titleAr: 'لغة SQL',
      titleEn: 'SQL Language',
      size: '4.5 MB',
      fileName: 'db-03.pdf',
      downloadPath: '/materials/8/download',
    ),
    LectureModel(
      id: 9,
      courseCode: 'IT 310',
      number: 4,
      titleAr: 'الاستعلامات المتقدمة',
      titleEn: 'Advanced Queries',
      size: '3.9 MB',
      fileName: 'db-04.pdf',
      downloadPath: '/materials/9/download',
    ),
    LectureModel(
      id: 10,
      courseCode: 'IT 310',
      number: 5,
      titleAr: 'التطبيع',
      titleEn: 'Normalization',
      size: '3.2 MB',
      fileName: 'db-05.pdf',
      downloadPath: '/materials/10/download',
    ),
    LectureModel(
      id: 11,
      courseCode: 'IT 310',
      number: 6,
      titleAr: 'مشروع قواعد البيانات',
      titleEn: 'Database Project',
      size: '2.6 MB',
      fileName: 'db-06.pdf',
      downloadPath: '/materials/11/download',
    ),
    LectureModel(
      id: 12,
      courseCode: 'IT 305',
      number: 1,
      titleAr: 'مقدمة شبكات الحاسوب',
      titleEn: 'Introduction to Computer Networks',
      size: '2.8 MB',
      fileName: 'net-01.pdf',
      downloadPath: '/materials/12/download',
    ),
    LectureModel(
      id: 13,
      courseCode: 'IT 305',
      number: 2,
      titleAr: 'نموذج OSI',
      titleEn: 'The OSI Model',
      size: '3.4 MB',
      fileName: 'net-02.pdf',
      downloadPath: '/materials/13/download',
    ),
    LectureModel(
      id: 14,
      courseCode: 'IT 305',
      number: 3,
      titleAr: 'بروتوكولات TCP/IP',
      titleEn: 'TCP/IP Protocols',
      size: '4.1 MB',
      fileName: 'net-03.pdf',
      downloadPath: '/materials/14/download',
    ),
    LectureModel(
      id: 15,
      courseCode: 'IT 305',
      number: 4,
      titleAr: 'العنونة والتوجيه',
      titleEn: 'Addressing and Routing',
      size: '3.7 MB',
      fileName: 'net-04.pdf',
      downloadPath: '/materials/15/download',
    ),
    LectureModel(
      id: 16,
      courseCode: 'IT 305',
      number: 5,
      titleAr: 'أمن الشبكات',
      titleEn: 'Network Security',
      size: '3.0 MB',
      fileName: 'net-05.pdf',
      downloadPath: '/materials/16/download',
    ),
    LectureModel(
      id: 17,
      courseCode: 'IT 330',
      number: 1,
      titleAr: 'مقدمة هندسة البرمجيات',
      titleEn: 'Introduction to Software Engineering',
      size: '2.5 MB',
      fileName: 'se-01.pdf',
      downloadPath: '/materials/17/download',
    ),
    LectureModel(
      id: 18,
      courseCode: 'IT 330',
      number: 2,
      titleAr: 'دورة حياة البرمجيات',
      titleEn: 'Software Life Cycle',
      size: '3.2 MB',
      fileName: 'se-02.pdf',
      downloadPath: '/materials/18/download',
    ),
    LectureModel(
      id: 19,
      courseCode: 'IT 330',
      number: 3,
      titleAr: 'متطلبات النظام',
      titleEn: 'System Requirements',
      size: '3.6 MB',
      fileName: 'se-03.pdf',
      downloadPath: '/materials/19/download',
    ),
    LectureModel(
      id: 20,
      courseCode: 'IT 330',
      number: 4,
      titleAr: 'التصميم المعماري',
      titleEn: 'Architectural Design',
      size: '4.0 MB',
      fileName: 'se-04.pdf',
      downloadPath: '/materials/20/download',
    ),
    LectureModel(
      id: 21,
      courseCode: 'IT 330',
      number: 5,
      titleAr: 'الاختبار والجودة',
      titleEn: 'Testing and Quality',
      size: '3.1 MB',
      fileName: 'se-05.pdf',
      downloadPath: '/materials/21/download',
    ),
    LectureModel(
      id: 22,
      courseCode: 'IT 320',
      number: 1,
      titleAr: 'مقدمة نظم التشغيل',
      titleEn: 'Introduction to Operating Systems',
      size: '2.9 MB',
      fileName: 'os-01.pdf',
      downloadPath: '/materials/22/download',
    ),
    LectureModel(
      id: 23,
      courseCode: 'IT 320',
      number: 2,
      titleAr: 'إدارة العمليات',
      titleEn: 'Process Management',
      size: '3.5 MB',
      fileName: 'os-02.pdf',
      downloadPath: '/materials/23/download',
    ),
    LectureModel(
      id: 24,
      courseCode: 'IT 320',
      number: 3,
      titleAr: 'إدارة الذاكرة',
      titleEn: 'Memory Management',
      size: '3.8 MB',
      fileName: 'os-03.pdf',
      downloadPath: '/materials/24/download',
    ),
    LectureModel(
      id: 25,
      courseCode: 'IT 320',
      number: 4,
      titleAr: 'أنظمة الملفات',
      titleEn: 'File Systems',
      size: '3.3 MB',
      fileName: 'os-04.pdf',
      downloadPath: '/materials/25/download',
    ),
    LectureModel(
      id: 26,
      courseCode: 'IT 411',
      number: 1,
      titleAr: 'مقدمة أمن المعلومات',
      titleEn: 'Introduction to Information Security',
      size: '2.6 MB',
      fileName: 'sec-01.pdf',
      downloadPath: '/materials/26/download',
    ),
    LectureModel(
      id: 27,
      courseCode: 'IT 411',
      number: 2,
      titleAr: 'التشفير',
      titleEn: 'Cryptography',
      size: '3.9 MB',
      fileName: 'sec-02.pdf',
      downloadPath: '/materials/27/download',
    ),
    LectureModel(
      id: 28,
      courseCode: 'IT 411',
      number: 3,
      titleAr: 'أمن الشبكات',
      titleEn: 'Network Security',
      size: '3.4 MB',
      fileName: 'sec-03.pdf',
      downloadPath: '/materials/28/download',
    ),
    LectureModel(
      id: 29,
      courseCode: 'IT 411',
      number: 4,
      titleAr: 'إدارة المخاطر',
      titleEn: 'Risk Management',
      size: '3.0 MB',
      fileName: 'sec-04.pdf',
      downloadPath: '/materials/29/download',
    ),
  ];

  static List<LectureModel> lecturesForCourse(String courseCode) => lectures
      .where((lecture) => lecture.courseCode == courseCode)
      .toList(growable: false);

  static Map<int, List<LectureModel>> get materialsByCourse {
    final map = <int, List<LectureModel>>{};
    for (final course in courses) {
      final id = course.id;
      if (id == null) {
        continue;
      }
      map[id] = lecturesForCourse(course.code);
    }
    return map;
  }

  // ---------------------------------------------------------------------------
  // Weekly schedule
  // ---------------------------------------------------------------------------
  static SessionModel _session({
    required String code,
    required int weekday,
    required String start,
    required String end,
    required String room,
    SessionType type = SessionType.lecture,
  }) {
    final course = courseByCode(code);
    return SessionModel(
      courseCode: code,
      courseNameAr: course.nameAr,
      courseNameEn: course.nameEn,
      teacherNameAr: course.doctorNameAr,
      teacherNameEn: course.doctorNameEn,
      weekday: weekday,
      startTime: start,
      endTime: end,
      room: room,
      type: type,
    );
  }

  static final List<SessionModel> sessions = <SessionModel>[
    // Saturday
    _session(
      code: 'IT 301',
      weekday: DateTime.saturday,
      start: '09:00',
      end: '10:30',
      room: '302',
    ),
    _session(
      code: 'IT 310',
      weekday: DateTime.saturday,
      start: '11:00',
      end: '13:00',
      room: '204',
      type: SessionType.lab,
    ),
    _session(
      code: 'IT 305',
      weekday: DateTime.saturday,
      start: '13:30',
      end: '15:00',
      room: '105',
    ),
    // Sunday
    _session(
      code: 'IT 330',
      weekday: DateTime.sunday,
      start: '09:00',
      end: '10:30',
      room: '201',
    ),
    _session(
      code: 'IT 320',
      weekday: DateTime.sunday,
      start: '11:00',
      end: '12:30',
      room: '203',
    ),
    // Monday
    _session(
      code: 'IT 301',
      weekday: DateTime.monday,
      start: '09:00',
      end: '10:30',
      room: '101',
      type: SessionType.lab,
    ),
    _session(
      code: 'IT 411',
      weekday: DateTime.monday,
      start: '11:00',
      end: '12:30',
      room: '205',
    ),
    _session(
      code: 'IT 310',
      weekday: DateTime.monday,
      start: '13:00',
      end: '14:30',
      room: '204',
    ),
    // Tuesday
    _session(
      code: 'IT 305',
      weekday: DateTime.tuesday,
      start: '09:00',
      end: '10:30',
      room: '105',
      type: SessionType.lab,
    ),
    _session(
      code: 'IT 330',
      weekday: DateTime.tuesday,
      start: '11:00',
      end: '12:30',
      room: '202',
      type: SessionType.lab,
    ),
    // Wednesday
    _session(
      code: 'IT 320',
      weekday: DateTime.wednesday,
      start: '09:00',
      end: '10:30',
      room: '203',
      type: SessionType.lab,
    ),
    _session(
      code: 'IT 411',
      weekday: DateTime.wednesday,
      start: '11:00',
      end: '12:30',
      room: '205',
      type: SessionType.lab,
    ),
    _session(
      code: 'IT 310',
      weekday: DateTime.wednesday,
      start: '13:00',
      end: '14:30',
      room: '204',
      type: SessionType.lab,
    ),
    // Thursday
    _session(
      code: 'IT 301',
      weekday: DateTime.thursday,
      start: '09:00',
      end: '10:30',
      room: '302',
    ),
    _session(
      code: 'IT 305',
      weekday: DateTime.thursday,
      start: '11:00',
      end: '12:30',
      room: '105',
    ),
  ];

  static List<SessionModel> sessionsForWeekday(int weekday) => sessions
      .where((session) => session.weekday == weekday)
      .toList(growable: false);

  static bool hasSessions(int weekday) =>
      sessions.any((session) => session.weekday == weekday);

  /// The six-day study week (Saturday → Thursday) for the given week offset.
  static List<DateTime> weekDays(int weekOffset) {
    final now = _now;
    final daysSinceSaturday = (now.weekday - DateTime.saturday + 7) % 7;
    final saturday = now
        .subtract(Duration(days: daysSinceSaturday))
        .add(Duration(days: weekOffset * 7));
    return List<DateTime>.generate(
      6,
      (index) => DateTime(saturday.year, saturday.month, saturday.day + index),
    );
  }

  static List<ScheduleDay> get scheduleDays {
    const labels = <int, String>{
      DateTime.sunday: 'الأحد',
      DateTime.monday: 'الاثنين',
      DateTime.tuesday: 'الثلاثاء',
      DateTime.wednesday: 'الأربعاء',
      DateTime.thursday: 'الخميس',
      DateTime.friday: 'الجمعة',
      DateTime.saturday: 'السبت',
    };
    const apiDay = <int, int>{
      DateTime.sunday: 1,
      DateTime.monday: 2,
      DateTime.tuesday: 3,
      DateTime.wednesday: 4,
      DateTime.thursday: 5,
      DateTime.friday: 6,
      DateTime.saturday: 7,
    };
    final today = _now.weekday;
    return <ScheduleDay>[
      for (final weekday in const <int>[
        DateTime.saturday,
        DateTime.sunday,
        DateTime.monday,
        DateTime.tuesday,
        DateTime.wednesday,
        DateTime.thursday,
      ])
        ScheduleDay(
          dayOfWeek: apiDay[weekday]!,
          label: labels[weekday]!,
          isToday: weekday == today,
          items: sessionsForWeekday(weekday),
        ),
    ];
  }

  // ---------------------------------------------------------------------------
  // Announcements
  // ---------------------------------------------------------------------------
  static final List<AnnouncementModel> announcements = <AnnouncementModel>[
    AnnouncementModel(
      id: 1,
      priority: 'important',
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
      id: 2,
      priority: 'urgent',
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
      id: 3,
      priority: 'important',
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
      id: 4,
      priority: 'normal',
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
      letterGrade: 'A',
      score: 92,
      semester: 0,
    ),
    GradeModel(
      courseCode: 'IT 305',
      nameAr: 'شبكات الحاسوب',
      nameEn: 'Computer Networks',
      hours: 3,
      letterGrade: 'A',
      score: 91,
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
      letterGrade: 'B+',
      score: 89,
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

  static const List<String> semesterLabels = <String>[
    'الفصل الأول 2025/2026',
    'الفصل الثاني 2025/2026',
    'الفصل الصيفي 2025/2026',
  ];

  // ---------------------------------------------------------------------------
  // Midterm / practical results
  // ---------------------------------------------------------------------------
  static const List<ResultModel> results = <ResultModel>[
    ResultModel(
      courseCode: 'IT 301',
      nameAr: 'تطوير الويب',
      nameEn: 'Web Development',
      coursework: 36,
      midterm: 18,
      finalScore: 38,
    ),
    ResultModel(
      courseCode: 'IT 305',
      nameAr: 'شبكات الحاسوب',
      nameEn: 'Computer Networks',
      coursework: 35,
      midterm: 17,
      finalScore: 37,
    ),
    ResultModel(
      courseCode: 'IT 310',
      nameAr: 'قواعد البيانات',
      nameEn: 'Database Management',
      coursework: 33,
      midterm: 16,
      finalScore: 35,
    ),
  ];

  static ResultModel? resultForCourse(String courseCode) {
    for (final result in results) {
      if (result.courseCode == courseCode) {
        return result;
      }
    }
    return null;
  }

  // ---------------------------------------------------------------------------
  // State builder for tests and previews
  // ---------------------------------------------------------------------------
  static const String demoEmail = 'student@university.edu';
  static const String demoPassword = '2024001';
  static const String demoToken = 'demo-token';

  static StudentState demoState() {
    final state = StudentState();
    state.seedDemo(
      student: profile,
      dashboard: DashboardData(
        student: profile,
        semester: semesterLabels.first,
        semesters: semesterLabels,
        stats: const DashboardStats(
          gpa: gpa,
          cumulativeGpa: gpa,
          completedCredits: completedHours,
          totalCredits: 128,
          currentCredits: 19,
          progressPercent: overallProgress * 100,
          coursesCount: 6,
          unreadAnnouncements: 3,
        ),
        todaySchedule: sessionsForWeekday(_now.weekday),
        announcements: announcements.take(3).toList(growable: false),
      ),
      courses: CoursesData(
        semester: semesterLabels.first,
        semesters: semesterLabels,
        courses: courses,
        rawEnrollments: _rawEnrollments(),
      ),
      schedule: ScheduleData(
        semester: semesterLabels.first,
        days: scheduleDays,
      ),
      grades: GradesData(
        cumulativeGpa: gpa,
        credits: 96,
        semesters: <SemesterGradeGroup>[
          for (var index = 0; index < semesterLabels.length; index++)
            SemesterGradeGroup(
              semester: semesterLabels[index],
              credits: hoursForSemester(index),
              gpa: gpa,
              cumulativeGpa: gpa,
              grades: gradesForSemester(index),
            ),
        ],
      ),
      announcements: announcements,
      materials: materialsByCourse,
    );
    return state;
  }

  static List<Map<String, dynamic>> _rawEnrollments() {
    return <Map<String, dynamic>>[
      for (final result in results)
        <String, dynamic>{
          'course': <String, dynamic>{
            'id': courseByCode(result.courseCode).id,
            'code': result.courseCode,
            'name': result.nameAr,
            'name_en': result.nameEn,
            'credits': courseByCode(result.courseCode).creditHours,
          },
          'scores': <String, dynamic>{
            'coursework': result.coursework,
            'midterm': result.midterm,
            'final': result.finalScore,
            'total': result.coursework + result.midterm + result.finalScore,
          },
          'is_graded': true,
          'semester': semesterLabels.first,
        },
    ];
  }
}
