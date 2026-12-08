import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In ar, this message translates to:
  /// **'UniMate'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In ar, this message translates to:
  /// **'رفيقك في الحياة الجامعية'**
  String get tagline;

  /// No description provided for @home.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get home;

  /// No description provided for @schedule.
  ///
  /// In ar, this message translates to:
  /// **'الجدول'**
  String get schedule;

  /// No description provided for @courses.
  ///
  /// In ar, this message translates to:
  /// **'المقررات'**
  String get courses;

  /// No description provided for @results.
  ///
  /// In ar, this message translates to:
  /// **'النتيجة'**
  String get results;

  /// No description provided for @profile.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get profile;

  /// No description provided for @announcements.
  ///
  /// In ar, this message translates to:
  /// **'الإعلانات'**
  String get announcements;

  /// No description provided for @comingSoon.
  ///
  /// In ar, this message translates to:
  /// **'هذه الميزة غير متاحة بعد'**
  String get comingSoon;

  /// No description provided for @noResults.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج'**
  String get noResults;

  /// No description provided for @today.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In ar, this message translates to:
  /// **'أمس'**
  String get yesterday;

  /// No description provided for @goodMorning.
  ///
  /// In ar, this message translates to:
  /// **'صباح الخير'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In ar, this message translates to:
  /// **'مساء الخير'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In ar, this message translates to:
  /// **'مساء الخير'**
  String get goodEvening;

  /// No description provided for @gpaCumulative.
  ///
  /// In ar, this message translates to:
  /// **'المعدل التراكمي'**
  String get gpaCumulative;

  /// No description provided for @progressLabel.
  ///
  /// In ar, this message translates to:
  /// **'إنجاز'**
  String get progressLabel;

  /// No description provided for @excellentPerformance.
  ///
  /// In ar, this message translates to:
  /// **'أداؤك ممتاز، استمر!'**
  String get excellentPerformance;

  /// No description provided for @creditHoursValue.
  ///
  /// In ar, this message translates to:
  /// **'{hours} ساعة معتمدة'**
  String creditHoursValue(int hours);

  /// No description provided for @levelValue.
  ///
  /// In ar, this message translates to:
  /// **'المستوى {level}'**
  String levelValue(int level);

  /// No description provided for @grades.
  ///
  /// In ar, this message translates to:
  /// **'الدرجات'**
  String get grades;

  /// No description provided for @coursesProgress.
  ///
  /// In ar, this message translates to:
  /// **'تقدمك في المواد'**
  String get coursesProgress;

  /// No description provided for @firstSemester.
  ///
  /// In ar, this message translates to:
  /// **'الفصل الأول'**
  String get firstSemester;

  /// No description provided for @secondSemester.
  ///
  /// In ar, this message translates to:
  /// **'الفصل الثاني'**
  String get secondSemester;

  /// No description provided for @summerSemester.
  ///
  /// In ar, this message translates to:
  /// **'الفصل الصيفي'**
  String get summerSemester;

  /// No description provided for @coursesCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} مقررات'**
  String coursesCount(int count);

  /// No description provided for @newAnnouncementsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} إعلانات جديدة'**
  String newAnnouncementsCount(int count);

  /// No description provided for @noLectures.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد محاضرات'**
  String get noLectures;

  /// No description provided for @announcementsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعلانات'**
  String get announcementsTitle;

  /// No description provided for @all.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get all;

  /// No description provided for @postponeLecture.
  ///
  /// In ar, this message translates to:
  /// **'تأجيل محاضرة'**
  String get postponeLecture;

  /// No description provided for @upcomingExam.
  ///
  /// In ar, this message translates to:
  /// **'اختبار قادم'**
  String get upcomingExam;

  /// No description provided for @holiday.
  ///
  /// In ar, this message translates to:
  /// **'إجازة'**
  String get holiday;

  /// No description provided for @fees.
  ///
  /// In ar, this message translates to:
  /// **'رسوم'**
  String get fees;

  /// No description provided for @newBadge.
  ///
  /// In ar, this message translates to:
  /// **'جديد'**
  String get newBadge;

  /// No description provided for @noAnnouncementsInCategory.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد إعلانات في هذا التصنيف'**
  String get noAnnouncementsInCategory;

  /// No description provided for @scheduleTitle.
  ///
  /// In ar, this message translates to:
  /// **'الجدول الدراسي'**
  String get scheduleTitle;

  /// No description provided for @scheduleSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'الفصل الأول · تقنية المعلومات'**
  String get scheduleSubtitle;

  /// No description provided for @tapDay.
  ///
  /// In ar, this message translates to:
  /// **'اضغط على اليوم'**
  String get tapDay;

  /// No description provided for @lecturesOnDate.
  ///
  /// In ar, this message translates to:
  /// **'محاضرات {date}'**
  String lecturesOnDate(String date);

  /// No description provided for @lecturesCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} محاضرات'**
  String lecturesCount(int count);

  /// No description provided for @lecture.
  ///
  /// In ar, this message translates to:
  /// **'محاضرة'**
  String get lecture;

  /// No description provided for @lab.
  ///
  /// In ar, this message translates to:
  /// **'معمل'**
  String get lab;

  /// No description provided for @lectureRoom.
  ///
  /// In ar, this message translates to:
  /// **'قاعة'**
  String get lectureRoom;

  /// No description provided for @labRoom.
  ///
  /// In ar, this message translates to:
  /// **'معمل'**
  String get labRoom;

  /// No description provided for @sat.
  ///
  /// In ar, this message translates to:
  /// **'سبت'**
  String get sat;

  /// No description provided for @sun.
  ///
  /// In ar, this message translates to:
  /// **'أحد'**
  String get sun;

  /// No description provided for @mon.
  ///
  /// In ar, this message translates to:
  /// **'اثنين'**
  String get mon;

  /// No description provided for @tue.
  ///
  /// In ar, this message translates to:
  /// **'ثلاثاء'**
  String get tue;

  /// No description provided for @wed.
  ///
  /// In ar, this message translates to:
  /// **'أربعاء'**
  String get wed;

  /// No description provided for @thu.
  ///
  /// In ar, this message translates to:
  /// **'خميس'**
  String get thu;

  /// No description provided for @fri.
  ///
  /// In ar, this message translates to:
  /// **'جمعة'**
  String get fri;

  /// No description provided for @coursesTitle.
  ///
  /// In ar, this message translates to:
  /// **'المواد الدراسية'**
  String get coursesTitle;

  /// No description provided for @coursesSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'الفصل الأول · تخصص تقنية المعلومات'**
  String get coursesSubtitle;

  /// No description provided for @searchCourse.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن مادة أو دكتور'**
  String get searchCourse;

  /// No description provided for @courseMeta.
  ///
  /// In ar, this message translates to:
  /// **'{hours} ساعات معتمدة · {lectures} محاضرات'**
  String courseMeta(int hours, int lectures);

  /// No description provided for @viewDetails.
  ///
  /// In ar, this message translates to:
  /// **'عرض التفاصيل'**
  String get viewDetails;

  /// No description provided for @courseDetailsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل المادة'**
  String get courseDetailsTitle;

  /// No description provided for @creditHours.
  ///
  /// In ar, this message translates to:
  /// **'ساعات معتمدة'**
  String get creditHours;

  /// No description provided for @completionRate.
  ///
  /// In ar, this message translates to:
  /// **'نسبة الإنجاز'**
  String get completionRate;

  /// No description provided for @lectures.
  ///
  /// In ar, this message translates to:
  /// **'المحاضرات'**
  String get lectures;

  /// No description provided for @references.
  ///
  /// In ar, this message translates to:
  /// **'المراجع'**
  String get references;

  /// No description provided for @lectureNumber.
  ///
  /// In ar, this message translates to:
  /// **'المحاضرة {number}'**
  String lectureNumber(int number);

  /// No description provided for @downloadStarted.
  ///
  /// In ar, this message translates to:
  /// **'تم بدء التحميل'**
  String get downloadStarted;

  /// No description provided for @fullCourseFile.
  ///
  /// In ar, this message translates to:
  /// **'ملف المقرر الكامل'**
  String get fullCourseFile;

  /// No description provided for @fullCourseFileDescription.
  ///
  /// In ar, this message translates to:
  /// **'يشمل جميع محاضرات المادة في ملف واحد'**
  String get fullCourseFileDescription;

  /// No description provided for @downloadFile.
  ///
  /// In ar, this message translates to:
  /// **'تحميل الملف'**
  String get downloadFile;

  /// No description provided for @resultTitle.
  ///
  /// In ar, this message translates to:
  /// **'النتيجة'**
  String get resultTitle;

  /// No description provided for @resultSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'الفصل الأول · تقنية المعلومات'**
  String get resultSubtitle;

  /// No description provided for @verifyIdentity.
  ///
  /// In ar, this message translates to:
  /// **'تحقق من هويتك'**
  String get verifyIdentity;

  /// No description provided for @verifySubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أدخل بريدك الجامعي ورقمك الجامعي لعرض درجاتك النصفي والعملي'**
  String get verifySubtitle;

  /// No description provided for @universityEmail.
  ///
  /// In ar, this message translates to:
  /// **'البريد الجامعي'**
  String get universityEmail;

  /// No description provided for @universityNumber.
  ///
  /// In ar, this message translates to:
  /// **'الرقم الجامعي'**
  String get universityNumber;

  /// No description provided for @universityNumberHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: 2024001'**
  String get universityNumberHint;

  /// No description provided for @resultEmailHint.
  ///
  /// In ar, this message translates to:
  /// **'name@university.edu'**
  String get resultEmailHint;

  /// No description provided for @showResult.
  ///
  /// In ar, this message translates to:
  /// **'عرض النتيجة'**
  String get showResult;

  /// No description provided for @resultPrivacy.
  ///
  /// In ar, this message translates to:
  /// **'تظهر النتيجة لصاحب الحساب فقط، ويجب أن تطابق بياناتك سجلات الجامعة.'**
  String get resultPrivacy;

  /// No description provided for @myResult.
  ///
  /// In ar, this message translates to:
  /// **'نتيجتي'**
  String get myResult;

  /// No description provided for @myResultSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'الفصل الأول · النصفي والعملي'**
  String get myResultSubtitle;

  /// No description provided for @hide.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء'**
  String get hide;

  /// No description provided for @midterm.
  ///
  /// In ar, this message translates to:
  /// **'النصفي'**
  String get midterm;

  /// No description provided for @practical.
  ///
  /// In ar, this message translates to:
  /// **'العملي'**
  String get practical;

  /// No description provided for @invalidStudentData.
  ///
  /// In ar, this message translates to:
  /// **'يرجى التحقق من البريد الجامعي والرقم الجامعي'**
  String get invalidStudentData;

  /// No description provided for @universityNumberRequired.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال الرقم الجامعي'**
  String get universityNumberRequired;

  /// No description provided for @gradesAndGpa.
  ///
  /// In ar, this message translates to:
  /// **'الدرجات والمعدل'**
  String get gradesAndGpa;

  /// No description provided for @gpa.
  ///
  /// In ar, this message translates to:
  /// **'المعدل التراكمي (GPA)'**
  String get gpa;

  /// No description provided for @academicRecord.
  ///
  /// In ar, this message translates to:
  /// **'السجل الأكاديمي للفصل'**
  String get academicRecord;

  /// No description provided for @hoursCount.
  ///
  /// In ar, this message translates to:
  /// **'{hours} ساعات'**
  String hoursCount(int hours);

  /// No description provided for @printAcademicRecord.
  ///
  /// In ar, this message translates to:
  /// **'طباعة السجل الأكاديمي'**
  String get printAcademicRecord;

  /// No description provided for @printStarted.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال السجل للطباعة'**
  String get printStarted;

  /// No description provided for @noGrades.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد درجات'**
  String get noGrades;

  /// No description provided for @profileTitle.
  ///
  /// In ar, this message translates to:
  /// **'الملف الشخصي'**
  String get profileTitle;

  /// No description provided for @majorLevel.
  ///
  /// In ar, this message translates to:
  /// **'تقنية المعلومات · المستوى {level}'**
  String majorLevel(int level);

  /// No description provided for @alerts.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه'**
  String get alerts;

  /// No description provided for @hours.
  ///
  /// In ar, this message translates to:
  /// **'ساعة'**
  String get hours;

  /// No description provided for @gpaShort.
  ///
  /// In ar, this message translates to:
  /// **'المعدل'**
  String get gpaShort;

  /// No description provided for @personalInfo.
  ///
  /// In ar, this message translates to:
  /// **'المعلومات الشخصية'**
  String get personalInfo;

  /// No description provided for @notifications.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notifications;

  /// No description provided for @language.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get language;

  /// No description provided for @darkMode.
  ///
  /// In ar, this message translates to:
  /// **'الوضع الداكن'**
  String get darkMode;

  /// No description provided for @privacy.
  ///
  /// In ar, this message translates to:
  /// **'الخصوصية'**
  String get privacy;

  /// No description provided for @settings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settings;

  /// No description provided for @languageArabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageEnglish.
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @logout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get logout;

  /// No description provided for @logoutQuestion.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد تسجيل الخروج من حسابك؟'**
  String get logoutQuestion;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @welcomeBack.
  ///
  /// In ar, this message translates to:
  /// **'مرحبًا بعودتك'**
  String get welcomeBack;

  /// No description provided for @loginSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'سجّل دخولك للمتابعة'**
  String get loginSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In ar, this message translates to:
  /// **'student@university.edu'**
  String get emailHint;

  /// No description provided for @emailRequired.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال البريد الإلكتروني'**
  String get emailRequired;

  /// No description provided for @emailInvalid.
  ///
  /// In ar, this message translates to:
  /// **'صيغة البريد الإلكتروني غير صحيحة'**
  String get emailInvalid;

  /// No description provided for @passwordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get passwordLabel;

  /// No description provided for @passwordRequired.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال كلمة المرور'**
  String get passwordRequired;

  /// No description provided for @passwordMin.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن لا تقل كلمة المرور عن 6 أرقام أو أحرف'**
  String get passwordMin;

  /// No description provided for @signIn.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get signIn;

  /// No description provided for @loginSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل الدخول بنجاح!'**
  String get loginSuccess;

  /// No description provided for @createAccount.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب جديد'**
  String get createAccount;

  /// No description provided for @forgotPassword.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get forgotPassword;

  /// No description provided for @orSignInWith.
  ///
  /// In ar, this message translates to:
  /// **'أو سجّل مع'**
  String get orSignInWith;

  /// No description provided for @registerTitle.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب جديد'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'رفيقك الأكاديمي المثالي لتنظيم دراستك\nوتحقيق أهدافك بذكاء'**
  String get registerSubtitle;

  /// No description provided for @basicInfo.
  ///
  /// In ar, this message translates to:
  /// **'البيانات الأساسية'**
  String get basicInfo;

  /// No description provided for @fullNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل'**
  String get fullNameLabel;

  /// No description provided for @fullNameHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسمك الثلاثي'**
  String get fullNameHint;

  /// No description provided for @fullNameRequired.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال اسمك الكامل'**
  String get fullNameRequired;

  /// No description provided for @studentIdLabel.
  ///
  /// In ar, this message translates to:
  /// **'الرقم الجامعي'**
  String get studentIdLabel;

  /// No description provided for @studentIdHint.
  ///
  /// In ar, this message translates to:
  /// **'4410...'**
  String get studentIdHint;

  /// No description provided for @requiredField.
  ///
  /// In ar, this message translates to:
  /// **'مطلوب'**
  String get requiredField;

  /// No description provided for @majorLabel.
  ///
  /// In ar, this message translates to:
  /// **'التخصص'**
  String get majorLabel;

  /// No description provided for @majorHint.
  ///
  /// In ar, this message translates to:
  /// **'هندسة...'**
  String get majorHint;

  /// No description provided for @securitySection.
  ///
  /// In ar, this message translates to:
  /// **'أمان الحساب'**
  String get securitySection;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور'**
  String get confirmPasswordLabel;

  /// No description provided for @confirmPasswordRequired.
  ///
  /// In ar, this message translates to:
  /// **'يرجى تأكيد كلمة المرور'**
  String get confirmPasswordRequired;

  /// No description provided for @passwordsMismatch.
  ///
  /// In ar, this message translates to:
  /// **'كلمات المرور غير متطابقة'**
  String get passwordsMismatch;

  /// No description provided for @createAccountButton.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء الحساب'**
  String get createAccountButton;

  /// No description provided for @registerSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم إنشاء الحساب بنجاح!'**
  String get registerSuccess;

  /// No description provided for @orRegisterWith.
  ///
  /// In ar, this message translates to:
  /// **'أو التسجيل بواسطة'**
  String get orRegisterWith;

  /// No description provided for @microsoft.
  ///
  /// In ar, this message translates to:
  /// **'مايكروسوفت'**
  String get microsoft;

  /// No description provided for @google.
  ///
  /// In ar, this message translates to:
  /// **'جوجل'**
  String get google;

  /// No description provided for @haveAccount.
  ///
  /// In ar, this message translates to:
  /// **'لديك حساب بالفعل؟'**
  String get haveAccount;

  /// No description provided for @signInLink.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get signInLink;

  /// No description provided for @forgotTitle.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get forgotTitle;

  /// No description provided for @forgotSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أدخل بريدك الجامعي وسنرسل لك رمز تحقق\nلإعادة تعيين كلمة المرور'**
  String get forgotSubtitle;

  /// No description provided for @sendCode.
  ///
  /// In ar, this message translates to:
  /// **'إرسال رمز التحقق'**
  String get sendCode;

  /// No description provided for @codeSent.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال رمز التحقق إلى بريدك الإلكتروني'**
  String get codeSent;

  /// No description provided for @verificationCode.
  ///
  /// In ar, this message translates to:
  /// **'رمز التحقق'**
  String get verificationCode;

  /// No description provided for @otpSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أدخل الرمز المكوّن من 4 أرقام المُرسل إلى'**
  String get otpSubtitle;

  /// No description provided for @enterFullCode.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال رمز التحقق كاملاً'**
  String get enterFullCode;

  /// No description provided for @invalidCode.
  ///
  /// In ar, this message translates to:
  /// **'رمز التحقق غير صحيح'**
  String get invalidCode;

  /// No description provided for @verifyCode.
  ///
  /// In ar, this message translates to:
  /// **'تحقق من الرمز'**
  String get verifyCode;

  /// No description provided for @resendQuestion.
  ///
  /// In ar, this message translates to:
  /// **'لم تستلم الرمز؟'**
  String get resendQuestion;

  /// No description provided for @resend.
  ///
  /// In ar, this message translates to:
  /// **'إعادة الإرسال'**
  String get resend;

  /// No description provided for @resendSent.
  ///
  /// In ar, this message translates to:
  /// **'تم إعادة إرسال الرمز'**
  String get resendSent;

  /// No description provided for @changeEmail.
  ///
  /// In ar, this message translates to:
  /// **'تغيير البريد الإلكتروني'**
  String get changeEmail;

  /// No description provided for @newPasswordTitle.
  ///
  /// In ar, this message translates to:
  /// **'كلمة مرور جديدة'**
  String get newPasswordTitle;

  /// No description provided for @newPasswordSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر كلمة مرور قوية لحماية حسابك\nولا تشاركها مع أي شخص'**
  String get newPasswordSubtitle;

  /// No description provided for @newPasswordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الجديدة'**
  String get newPasswordLabel;

  /// No description provided for @savePassword.
  ///
  /// In ar, this message translates to:
  /// **'حفظ كلمة المرور'**
  String get savePassword;

  /// No description provided for @passwordChanged.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير كلمة المرور بنجاح!'**
  String get passwordChanged;

  /// No description provided for @rememberPassword.
  ///
  /// In ar, this message translates to:
  /// **'تذكرت كلمة المرور؟'**
  String get rememberPassword;

  /// No description provided for @otpTimer.
  ///
  /// In ar, this message translates to:
  /// **'{seconds} ث'**
  String otpTimer(int seconds);

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// No description provided for @loadError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل البيانات'**
  String get loadError;

  /// No description provided for @noCourses.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مواد مسجّلة'**
  String get noCourses;

  /// No description provided for @noMaterials.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد ملفات محاضرات'**
  String get noMaterials;

  /// No description provided for @noAnnouncements.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد إعلانات'**
  String get noAnnouncements;

  /// No description provided for @loginIdentifierLabel.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني أو الرقم الجامعي'**
  String get loginIdentifierLabel;

  /// No description provided for @loginIdentifierHint.
  ///
  /// In ar, this message translates to:
  /// **'student@university.edu أو 2024001'**
  String get loginIdentifierHint;

  /// No description provided for @loginIdentifierRequired.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال البريد الإلكتروني أو الرقم الجامعي'**
  String get loginIdentifierRequired;

  /// No description provided for @activateAccount.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل بالرقم الجامعي'**
  String get activateAccount;

  /// No description provided for @activateTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل الحساب'**
  String get activateTitle;

  /// No description provided for @activateSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقمك الجامعي والبريد أو الجوال المسجّل في الجامعة لتفعيل حسابك في التطبيق'**
  String get activateSubtitle;

  /// No description provided for @contactLabel.
  ///
  /// In ar, this message translates to:
  /// **'البريد أو الجوال المسجّل'**
  String get contactLabel;

  /// No description provided for @contactHint.
  ///
  /// In ar, this message translates to:
  /// **'student@university.edu أو 05xxxxxxxx'**
  String get contactHint;

  /// No description provided for @contactRequired.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال البريد أو الجوال المسجّل'**
  String get contactRequired;

  /// No description provided for @activateButton.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل الحساب'**
  String get activateButton;

  /// No description provided for @activationSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم تفعيل حسابك بنجاح!'**
  String get activationSuccess;

  /// No description provided for @alreadyActivated.
  ///
  /// In ar, this message translates to:
  /// **'حسابك مفعّل مسبقاً. سجّل الدخول.'**
  String get alreadyActivated;

  /// No description provided for @invalidActivation.
  ///
  /// In ar, this message translates to:
  /// **'البيانات غير مطابقة. تحقق من الرقم الجامعي والبريد أو الجوال المسجل.'**
  String get invalidActivation;

  /// No description provided for @priorityNormal.
  ///
  /// In ar, this message translates to:
  /// **'عادي'**
  String get priorityNormal;

  /// No description provided for @priorityImportant.
  ///
  /// In ar, this message translates to:
  /// **'مهم'**
  String get priorityImportant;

  /// No description provided for @priorityUrgent.
  ///
  /// In ar, this message translates to:
  /// **'عاجل'**
  String get priorityUrgent;

  /// No description provided for @coursework.
  ///
  /// In ar, this message translates to:
  /// **'أعمال الفصل'**
  String get coursework;

  /// No description provided for @finalExam.
  ///
  /// In ar, this message translates to:
  /// **'النهائي'**
  String get finalExam;

  /// No description provided for @semesterDepartment.
  ///
  /// In ar, this message translates to:
  /// **'{semester} · {department}'**
  String semesterDepartment(String semester, String department);

  /// No description provided for @departmentLevel.
  ///
  /// In ar, this message translates to:
  /// **'{department} · المستوى {level}'**
  String departmentLevel(String department, int level);

  /// No description provided for @fileDownloaded.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ الملف بنجاح'**
  String get fileDownloaded;

  /// No description provided for @downloadFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تنزيل الملف'**
  String get downloadFailed;

  /// No description provided for @sessionExpired.
  ///
  /// In ar, this message translates to:
  /// **'انتهت الجلسة. سجّل الدخول من جديد.'**
  String get sessionExpired;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
