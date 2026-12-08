// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'UniMate';

  @override
  String get tagline => 'رفيقك في الحياة الجامعية';

  @override
  String get home => 'الرئيسية';

  @override
  String get schedule => 'الجدول';

  @override
  String get courses => 'المقررات';

  @override
  String get results => 'النتيجة';

  @override
  String get profile => 'حسابي';

  @override
  String get announcements => 'الإعلانات';

  @override
  String get comingSoon => 'هذه الميزة غير متاحة بعد';

  @override
  String get noResults => 'لا توجد نتائج';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'أمس';

  @override
  String get goodMorning => 'صباح الخير';

  @override
  String get goodAfternoon => 'مساء الخير';

  @override
  String get goodEvening => 'مساء الخير';

  @override
  String get gpaCumulative => 'المعدل التراكمي';

  @override
  String get progressLabel => 'إنجاز';

  @override
  String get excellentPerformance => 'أداؤك ممتاز، استمر!';

  @override
  String creditHoursValue(int hours) {
    return '$hours ساعة معتمدة';
  }

  @override
  String levelValue(int level) {
    return 'المستوى $level';
  }

  @override
  String get grades => 'الدرجات';

  @override
  String get coursesProgress => 'تقدمك في المواد';

  @override
  String get firstSemester => 'الفصل الأول';

  @override
  String get secondSemester => 'الفصل الثاني';

  @override
  String get summerSemester => 'الفصل الصيفي';

  @override
  String coursesCount(int count) {
    return '$count مقررات';
  }

  @override
  String newAnnouncementsCount(int count) {
    return '$count إعلانات جديدة';
  }

  @override
  String get noLectures => 'لا توجد محاضرات';

  @override
  String get announcementsTitle => 'الإعلانات';

  @override
  String get all => 'الكل';

  @override
  String get postponeLecture => 'تأجيل محاضرة';

  @override
  String get upcomingExam => 'اختبار قادم';

  @override
  String get holiday => 'إجازة';

  @override
  String get fees => 'رسوم';

  @override
  String get newBadge => 'جديد';

  @override
  String get noAnnouncementsInCategory => 'لا توجد إعلانات في هذا التصنيف';

  @override
  String get scheduleTitle => 'الجدول الدراسي';

  @override
  String get scheduleSubtitle => 'الفصل الأول · تقنية المعلومات';

  @override
  String get tapDay => 'اضغط على اليوم';

  @override
  String lecturesOnDate(String date) {
    return 'محاضرات $date';
  }

  @override
  String lecturesCount(int count) {
    return '$count محاضرات';
  }

  @override
  String get lecture => 'محاضرة';

  @override
  String get lab => 'معمل';

  @override
  String get lectureRoom => 'قاعة';

  @override
  String get labRoom => 'معمل';

  @override
  String get sat => 'سبت';

  @override
  String get sun => 'أحد';

  @override
  String get mon => 'اثنين';

  @override
  String get tue => 'ثلاثاء';

  @override
  String get wed => 'أربعاء';

  @override
  String get thu => 'خميس';

  @override
  String get fri => 'جمعة';

  @override
  String get coursesTitle => 'المواد الدراسية';

  @override
  String get coursesSubtitle => 'الفصل الأول · تخصص تقنية المعلومات';

  @override
  String get searchCourse => 'ابحث عن مادة أو دكتور';

  @override
  String courseMeta(int hours, int lectures) {
    return '$hours ساعات معتمدة · $lectures محاضرات';
  }

  @override
  String get viewDetails => 'عرض التفاصيل';

  @override
  String get courseDetailsTitle => 'تفاصيل المادة';

  @override
  String get creditHours => 'ساعات معتمدة';

  @override
  String get completionRate => 'نسبة الإنجاز';

  @override
  String get lectures => 'المحاضرات';

  @override
  String get references => 'المراجع';

  @override
  String lectureNumber(int number) {
    return 'المحاضرة $number';
  }

  @override
  String get downloadStarted => 'تم بدء التحميل';

  @override
  String get fullCourseFile => 'ملف المقرر الكامل';

  @override
  String get fullCourseFileDescription =>
      'يشمل جميع محاضرات المادة في ملف واحد';

  @override
  String get downloadFile => 'تحميل الملف';

  @override
  String get resultTitle => 'النتيجة';

  @override
  String get resultSubtitle => 'الفصل الأول · تقنية المعلومات';

  @override
  String get verifyIdentity => 'تحقق من هويتك';

  @override
  String get verifySubtitle =>
      'أدخل بريدك الجامعي ورقمك الجامعي لعرض درجاتك النصفي والعملي';

  @override
  String get universityEmail => 'البريد الجامعي';

  @override
  String get universityNumber => 'الرقم الجامعي';

  @override
  String get universityNumberHint => 'مثال: 2024001';

  @override
  String get resultEmailHint => 'name@university.edu';

  @override
  String get showResult => 'عرض النتيجة';

  @override
  String get resultPrivacy =>
      'تظهر النتيجة لصاحب الحساب فقط، ويجب أن تطابق بياناتك سجلات الجامعة.';

  @override
  String get myResult => 'نتيجتي';

  @override
  String get myResultSubtitle => 'الفصل الأول · النصفي والعملي';

  @override
  String get hide => 'إخفاء';

  @override
  String get midterm => 'النصفي';

  @override
  String get practical => 'العملي';

  @override
  String get invalidStudentData =>
      'يرجى التحقق من البريد الجامعي والرقم الجامعي';

  @override
  String get universityNumberRequired => 'يرجى إدخال الرقم الجامعي';

  @override
  String get gradesAndGpa => 'الدرجات والمعدل';

  @override
  String get gpa => 'المعدل التراكمي (GPA)';

  @override
  String get academicRecord => 'السجل الأكاديمي للفصل';

  @override
  String hoursCount(int hours) {
    return '$hours ساعات';
  }

  @override
  String get printAcademicRecord => 'طباعة السجل الأكاديمي';

  @override
  String get printStarted => 'تم إرسال السجل للطباعة';

  @override
  String get noGrades => 'لا توجد درجات';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String majorLevel(int level) {
    return 'تقنية المعلومات · المستوى $level';
  }

  @override
  String get alerts => 'تنبيه';

  @override
  String get hours => 'ساعة';

  @override
  String get gpaShort => 'المعدل';

  @override
  String get personalInfo => 'المعلومات الشخصية';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get language => 'اللغة';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get privacy => 'الخصوصية';

  @override
  String get settings => 'الإعدادات';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get logoutQuestion => 'هل تريد تسجيل الخروج من حسابك؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get welcomeBack => 'مرحبًا بعودتك';

  @override
  String get loginSubtitle => 'سجّل دخولك للمتابعة';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get emailHint => 'student@university.edu';

  @override
  String get emailRequired => 'يرجى إدخال البريد الإلكتروني';

  @override
  String get emailInvalid => 'صيغة البريد الإلكتروني غير صحيحة';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get passwordRequired => 'يرجى إدخال كلمة المرور';

  @override
  String get passwordMin => 'يجب أن لا تقل كلمة المرور عن 6 أرقام أو أحرف';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get loginSuccess => 'تم تسجيل الدخول بنجاح!';

  @override
  String get createAccount => 'إنشاء حساب جديد';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get orSignInWith => 'أو سجّل مع';

  @override
  String get registerTitle => 'إنشاء حساب جديد';

  @override
  String get registerSubtitle =>
      'رفيقك الأكاديمي المثالي لتنظيم دراستك\nوتحقيق أهدافك بذكاء';

  @override
  String get basicInfo => 'البيانات الأساسية';

  @override
  String get fullNameLabel => 'الاسم الكامل';

  @override
  String get fullNameHint => 'أدخل اسمك الثلاثي';

  @override
  String get fullNameRequired => 'يرجى إدخال اسمك الكامل';

  @override
  String get studentIdLabel => 'الرقم الجامعي';

  @override
  String get studentIdHint => '4410...';

  @override
  String get requiredField => 'مطلوب';

  @override
  String get majorLabel => 'التخصص';

  @override
  String get majorHint => 'هندسة...';

  @override
  String get securitySection => 'أمان الحساب';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get confirmPasswordRequired => 'يرجى تأكيد كلمة المرور';

  @override
  String get passwordsMismatch => 'كلمات المرور غير متطابقة';

  @override
  String get createAccountButton => 'إنشاء الحساب';

  @override
  String get registerSuccess => 'تم إنشاء الحساب بنجاح!';

  @override
  String get orRegisterWith => 'أو التسجيل بواسطة';

  @override
  String get microsoft => 'مايكروسوفت';

  @override
  String get google => 'جوجل';

  @override
  String get haveAccount => 'لديك حساب بالفعل؟';

  @override
  String get signInLink => 'تسجيل الدخول';

  @override
  String get forgotTitle => 'نسيت كلمة المرور؟';

  @override
  String get forgotSubtitle =>
      'أدخل بريدك الجامعي وسنرسل لك رمز تحقق\nلإعادة تعيين كلمة المرور';

  @override
  String get sendCode => 'إرسال رمز التحقق';

  @override
  String get codeSent => 'تم إرسال رمز التحقق إلى بريدك الإلكتروني';

  @override
  String get verificationCode => 'رمز التحقق';

  @override
  String get otpSubtitle => 'أدخل الرمز المكوّن من 4 أرقام المُرسل إلى';

  @override
  String get enterFullCode => 'يرجى إدخال رمز التحقق كاملاً';

  @override
  String get invalidCode => 'رمز التحقق غير صحيح';

  @override
  String get verifyCode => 'تحقق من الرمز';

  @override
  String get resendQuestion => 'لم تستلم الرمز؟';

  @override
  String get resend => 'إعادة الإرسال';

  @override
  String get resendSent => 'تم إعادة إرسال الرمز';

  @override
  String get changeEmail => 'تغيير البريد الإلكتروني';

  @override
  String get newPasswordTitle => 'كلمة مرور جديدة';

  @override
  String get newPasswordSubtitle =>
      'اختر كلمة مرور قوية لحماية حسابك\nولا تشاركها مع أي شخص';

  @override
  String get newPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get savePassword => 'حفظ كلمة المرور';

  @override
  String get passwordChanged => 'تم تغيير كلمة المرور بنجاح!';

  @override
  String get rememberPassword => 'تذكرت كلمة المرور؟';

  @override
  String otpTimer(int seconds) {
    return '$seconds ث';
  }

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get loadError => 'تعذّر تحميل البيانات';

  @override
  String get noCourses => 'لا توجد مواد مسجّلة';

  @override
  String get noMaterials => 'لا توجد ملفات محاضرات';

  @override
  String get noAnnouncements => 'لا توجد إعلانات';

  @override
  String get loginIdentifierLabel => 'البريد الإلكتروني أو الرقم الجامعي';

  @override
  String get loginIdentifierHint => 'student@university.edu أو 2024001';

  @override
  String get loginIdentifierRequired =>
      'يرجى إدخال البريد الإلكتروني أو الرقم الجامعي';

  @override
  String get activateAccount => 'تفعيل بالرقم الجامعي';

  @override
  String get activateTitle => 'تفعيل الحساب';

  @override
  String get activateSubtitle =>
      'أدخل رقمك الجامعي والبريد أو الجوال المسجّل في الجامعة لتفعيل حسابك في التطبيق';

  @override
  String get contactLabel => 'البريد أو الجوال المسجّل';

  @override
  String get contactHint => 'student@university.edu أو 05xxxxxxxx';

  @override
  String get contactRequired => 'يرجى إدخال البريد أو الجوال المسجّل';

  @override
  String get activateButton => 'تفعيل الحساب';

  @override
  String get activationSuccess => 'تم تفعيل حسابك بنجاح!';

  @override
  String get alreadyActivated => 'حسابك مفعّل مسبقاً. سجّل الدخول.';

  @override
  String get invalidActivation =>
      'البيانات غير مطابقة. تحقق من الرقم الجامعي والبريد أو الجوال المسجل.';

  @override
  String get priorityNormal => 'عادي';

  @override
  String get priorityImportant => 'مهم';

  @override
  String get priorityUrgent => 'عاجل';

  @override
  String get coursework => 'أعمال الفصل';

  @override
  String get finalExam => 'النهائي';

  @override
  String semesterDepartment(String semester, String department) {
    return '$semester · $department';
  }

  @override
  String departmentLevel(String department, int level) {
    return '$department · المستوى $level';
  }

  @override
  String get fileDownloaded => 'تم حفظ الملف بنجاح';

  @override
  String get downloadFailed => 'تعذّر تنزيل الملف';

  @override
  String get sessionExpired => 'انتهت الجلسة. سجّل الدخول من جديد.';
}
