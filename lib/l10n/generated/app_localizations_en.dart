// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'UniMate';

  @override
  String get tagline => 'Your companion in university life';

  @override
  String get home => 'Home';

  @override
  String get schedule => 'Schedule';

  @override
  String get courses => 'Courses';

  @override
  String get results => 'Result';

  @override
  String get profile => 'Profile';

  @override
  String get announcements => 'Announcements';

  @override
  String get comingSoon => 'This feature is not available yet';

  @override
  String get noResults => 'No results found';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get goodMorning => 'Good morning';

  @override
  String get goodAfternoon => 'Good afternoon';

  @override
  String get goodEvening => 'Good evening';

  @override
  String get gpaCumulative => 'Cumulative GPA';

  @override
  String get progressLabel => 'progress';

  @override
  String get excellentPerformance => 'Excellent performance, keep it up!';

  @override
  String creditHoursValue(int hours) {
    return '$hours credit hours';
  }

  @override
  String levelValue(int level) {
    return 'Level $level';
  }

  @override
  String get grades => 'Grades';

  @override
  String get coursesProgress => 'Your courses progress';

  @override
  String get firstSemester => 'First semester';

  @override
  String get secondSemester => 'Second semester';

  @override
  String get summerSemester => 'Summer semester';

  @override
  String coursesCount(int count) {
    return '$count courses';
  }

  @override
  String newAnnouncementsCount(int count) {
    return '$count new announcements';
  }

  @override
  String get noLectures => 'No lectures';

  @override
  String get announcementsTitle => 'Announcements';

  @override
  String get all => 'All';

  @override
  String get postponeLecture => 'Lecture postponed';

  @override
  String get upcomingExam => 'Upcoming exam';

  @override
  String get holiday => 'Holiday';

  @override
  String get fees => 'Fees';

  @override
  String get newBadge => 'New';

  @override
  String get noAnnouncementsInCategory => 'No announcements in this category';

  @override
  String get scheduleTitle => 'Class schedule';

  @override
  String get scheduleSubtitle => 'First semester · Information Technology';

  @override
  String get tapDay => 'Tap a day';

  @override
  String lecturesOnDate(String date) {
    return 'Lectures of $date';
  }

  @override
  String lecturesCount(int count) {
    return '$count lectures';
  }

  @override
  String get lecture => 'Lecture';

  @override
  String get lab => 'Lab';

  @override
  String get lectureRoom => 'Room';

  @override
  String get labRoom => 'Lab';

  @override
  String get sat => 'Sat';

  @override
  String get sun => 'Sun';

  @override
  String get mon => 'Mon';

  @override
  String get tue => 'Tue';

  @override
  String get wed => 'Wed';

  @override
  String get thu => 'Thu';

  @override
  String get fri => 'Fri';

  @override
  String get coursesTitle => 'Courses';

  @override
  String get coursesSubtitle => 'First semester · Information Technology';

  @override
  String get searchCourse => 'Search for a course or doctor';

  @override
  String courseMeta(int hours, int lectures) {
    return '$hours credit hours · $lectures lectures';
  }

  @override
  String get viewDetails => 'View details';

  @override
  String get courseDetailsTitle => 'Course details';

  @override
  String get creditHours => 'Credit hours';

  @override
  String get completionRate => 'Completion';

  @override
  String get lectures => 'Lectures';

  @override
  String get references => 'References';

  @override
  String lectureNumber(int number) {
    return 'Lecture $number';
  }

  @override
  String get downloadStarted => 'Download started';

  @override
  String get fullCourseFile => 'Full course file';

  @override
  String get fullCourseFileDescription =>
      'Includes all course lectures in a single file';

  @override
  String get downloadFile => 'Download file';

  @override
  String get resultTitle => 'Result';

  @override
  String get resultSubtitle => 'First semester · Information Technology';

  @override
  String get verifyIdentity => 'Verify your identity';

  @override
  String get verifySubtitle =>
      'Enter your university email and university number to view your midterm and practical grades';

  @override
  String get universityEmail => 'University email';

  @override
  String get universityNumber => 'University number';

  @override
  String get universityNumberHint => 'Example: 2024001';

  @override
  String get resultEmailHint => 'name@university.edu';

  @override
  String get showResult => 'Show result';

  @override
  String get resultPrivacy =>
      'The result is only visible to the account owner, and your data must match the university records.';

  @override
  String get myResult => 'My result';

  @override
  String get myResultSubtitle => 'First semester · Midterm and practical';

  @override
  String get hide => 'Hide';

  @override
  String get midterm => 'Midterm';

  @override
  String get practical => 'Practical';

  @override
  String get invalidStudentData =>
      'Please check your university email and number';

  @override
  String get universityNumberRequired => 'Please enter your university number';

  @override
  String get gradesAndGpa => 'Grades & GPA';

  @override
  String get gpa => 'Cumulative GPA';

  @override
  String get academicRecord => 'Semester academic record';

  @override
  String hoursCount(int hours) {
    return '$hours hours';
  }

  @override
  String get printAcademicRecord => 'Print academic record';

  @override
  String get printStarted => 'Academic record sent to print';

  @override
  String get noGrades => 'No grades';

  @override
  String get profileTitle => 'Profile';

  @override
  String majorLevel(int level) {
    return 'Information Technology · Level $level';
  }

  @override
  String get alerts => 'Alert';

  @override
  String get hours => 'Hours';

  @override
  String get gpaShort => 'GPA';

  @override
  String get personalInfo => 'Personal information';

  @override
  String get notifications => 'Notifications';

  @override
  String get language => 'Language';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get privacy => 'Privacy';

  @override
  String get settings => 'Settings';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get logout => 'Log out';

  @override
  String get logoutQuestion => 'Do you want to log out of your account?';

  @override
  String get cancel => 'Cancel';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get loginSubtitle => 'Sign in to continue';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailHint => 'student@university.edu';

  @override
  String get emailRequired => 'Please enter your email';

  @override
  String get emailInvalid => 'Invalid email format';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordRequired => 'Please enter your password';

  @override
  String get passwordMin => 'Password must be at least 6 characters';

  @override
  String get signIn => 'Sign In';

  @override
  String get loginSuccess => 'Signed in successfully!';

  @override
  String get createAccount => 'Create new account';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get orSignInWith => 'Or sign in with';

  @override
  String get registerTitle => 'Create new account';

  @override
  String get registerSubtitle =>
      'Your ideal academic companion to organize\nyour studies and achieve your goals';

  @override
  String get basicInfo => 'Basic information';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get fullNameHint => 'Enter your full name';

  @override
  String get fullNameRequired => 'Please enter your full name';

  @override
  String get studentIdLabel => 'University number';

  @override
  String get studentIdHint => '4410...';

  @override
  String get requiredField => 'Required';

  @override
  String get majorLabel => 'Major';

  @override
  String get majorHint => 'Engineering...';

  @override
  String get securitySection => 'Account security';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get confirmPasswordRequired => 'Please confirm your password';

  @override
  String get passwordsMismatch => 'Passwords do not match';

  @override
  String get createAccountButton => 'Create account';

  @override
  String get registerSuccess => 'Account created successfully!';

  @override
  String get orRegisterWith => 'Or register with';

  @override
  String get microsoft => 'Microsoft';

  @override
  String get google => 'Google';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get signInLink => 'Sign in';

  @override
  String get forgotTitle => 'Forgot password?';

  @override
  String get forgotSubtitle =>
      'Enter your university email and we will send you\na verification code to reset your password';

  @override
  String get sendCode => 'Send verification code';

  @override
  String get codeSent => 'A verification code was sent to your email';

  @override
  String get verificationCode => 'Verification code';

  @override
  String get otpSubtitle => 'Enter the 4-digit code sent to';

  @override
  String get enterFullCode => 'Please enter the full verification code';

  @override
  String get invalidCode => 'Invalid verification code';

  @override
  String get verifyCode => 'Verify code';

  @override
  String get resendQuestion => 'Didn\'t receive the code?';

  @override
  String get resend => 'Resend';

  @override
  String get resendSent => 'Code resent';

  @override
  String get changeEmail => 'Change email';

  @override
  String get newPasswordTitle => 'New password';

  @override
  String get newPasswordSubtitle =>
      'Choose a strong password to protect your account\nand never share it with anyone';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get savePassword => 'Save password';

  @override
  String get passwordChanged => 'Password changed successfully!';

  @override
  String get rememberPassword => 'Remember your password?';

  @override
  String otpTimer(int seconds) {
    return '${seconds}s';
  }

  @override
  String get retry => 'Retry';

  @override
  String get loadError => 'Couldn\'t load the data';

  @override
  String get noCourses => 'No enrolled courses';

  @override
  String get noMaterials => 'No lecture materials';

  @override
  String get noAnnouncements => 'No announcements';

  @override
  String get loginIdentifierLabel => 'Email or university number';

  @override
  String get loginIdentifierHint => 'student@university.edu or 2024001';

  @override
  String get loginIdentifierRequired =>
      'Please enter your email or university number';

  @override
  String get activateAccount => 'Activate with university number';

  @override
  String get activateTitle => 'Activate account';

  @override
  String get activateSubtitle =>
      'Enter your university number and the registered email or phone to activate your account in the app';

  @override
  String get contactLabel => 'Registered email or phone';

  @override
  String get contactHint => 'student@university.edu or 05xxxxxxxx';

  @override
  String get contactRequired => 'Please enter the registered email or phone';

  @override
  String get activateButton => 'Activate account';

  @override
  String get activationSuccess => 'Your account was activated successfully!';

  @override
  String get alreadyActivated => 'Your account is already activated. Sign in.';

  @override
  String get invalidActivation =>
      'The details do not match. Check your university number and registered email or phone.';

  @override
  String get priorityNormal => 'Normal';

  @override
  String get priorityImportant => 'Important';

  @override
  String get priorityUrgent => 'Urgent';

  @override
  String get coursework => 'Coursework';

  @override
  String get finalExam => 'Final';

  @override
  String semesterDepartment(String semester, String department) {
    return '$semester · $department';
  }

  @override
  String departmentLevel(String department, int level) {
    return '$department · Level $level';
  }

  @override
  String get fileDownloaded => 'File saved successfully';

  @override
  String get downloadFailed => 'Couldn\'t download the file';

  @override
  String get sessionExpired => 'Your session expired. Please sign in again.';
}
