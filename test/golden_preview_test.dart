import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:uni_mate/core/app_theme.dart';
import 'package:uni_mate/data/app_data.dart';
import 'package:uni_mate/l10n/generated/app_localizations.dart';
import 'package:uni_mate/screens/announcements/announcements_screen.dart';
import 'package:uni_mate/screens/course_details/course_details_screen.dart';
import 'package:uni_mate/screens/courses/courses_screen.dart';
import 'package:uni_mate/screens/forgot_password/forgot_password_screen.dart';
import 'package:uni_mate/screens/grades/grades_screen.dart';
import 'package:uni_mate/screens/home/home_screen.dart';
import 'package:uni_mate/screens/login/login_screen.dart';
import 'package:uni_mate/screens/profile/profile_screen.dart';
import 'package:uni_mate/screens/register/register_screen.dart';
import 'package:uni_mate/screens/result/result_screen.dart';
import 'package:uni_mate/screens/schedule/schedule_screen.dart';

Future<void> _loadFonts() async {
  final cairo = FontLoader('Cairo');
  for (final name in <String>['Regular', 'Medium', 'SemiBold', 'Bold']) {
    cairo.addFont(rootBundle.load('assets/fonts/Cairo-$name.ttf'));
  }
  await cairo.load();

  final icons = FontLoader('MaterialIcons');
  final bytes = await File(
    r'C:\flutter\bin\cache\artifacts\material_fonts\materialicons-regular.otf',
  ).readAsBytes();
  icons.addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
  await icons.load();
}

Widget _wrap(Widget child) {
  return MaterialApp(
    locale: const Locale('ar'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    theme: AppTheme.lightTheme,
    debugShowCheckedModeBanner: false,
    home: child,
  );
}

Future<void> _capture(
  WidgetTester tester,
  Widget child,
  String name, {
  Future<void> Function()? afterPump,
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(_wrap(child));
  await tester.runAsync(() async {
    await precacheImage(
      const AssetImage('assets/icon/app_icon.png'),
      tester.element(find.byType(MaterialApp)),
    );
  });
  await tester.pumpAndSettle();
  if (afterPump != null) {
    await afterPump();
    await tester.pumpAndSettle();
  }
  await expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('goldens/$name.png'),
  );
}

void main() {
  setUpAll(_loadFonts);

  testWidgets('home', (tester) async {
    await _capture(tester, const HomeScreen(), '01_home');
  });

  testWidgets('announcements', (tester) async {
    await _capture(tester, const AnnouncementsScreen(), '02_announcements');
  });

  testWidgets('schedule', (tester) async {
    await _capture(tester, const ScheduleScreen(), '03_schedule');
  });

  testWidgets('courses', (tester) async {
    await _capture(tester, const CoursesScreen(), '04_courses');
  });

  testWidgets('course details', (tester) async {
    await _capture(
      tester,
      CourseDetailsScreen(course: AppData.courses.first),
      '05_course_details',
    );
  });

  testWidgets('course references', (tester) async {
    final loc = lookupAppLocalizations(const Locale('ar'));
    await _capture(
      tester,
      CourseDetailsScreen(course: AppData.courses.first),
      '06_course_references',
      afterPump: () async {
        await tester.tap(find.text(loc.references));
      },
    );
  });

  testWidgets('result verification', (tester) async {
    await _capture(tester, const ResultScreen(), '07_result_verify');
  });

  testWidgets('my result', (tester) async {
    final loc = lookupAppLocalizations(const Locale('ar'));
    await _capture(
      tester,
      const ResultScreen(),
      '08_my_result',
      afterPump: () async {
        await tester.enterText(
          find.byType(TextFormField).first,
          'student@university.edu',
        );
        await tester.enterText(find.byType(TextFormField).last, '2024001');
        await tester.ensureVisible(find.text(loc.showResult));
        await tester.pumpAndSettle();
        await tester.tap(find.text(loc.showResult));
      },
    );
  });

  testWidgets('grades', (tester) async {
    await _capture(tester, const GradesScreen(), '09_grades');
  });

  testWidgets('profile', (tester) async {
    await _capture(tester, const ProfileScreen(), '10_profile');
  });

  testWidgets('login', (tester) async {
    await _capture(tester, const LoginScreen(), '11_login');
  });

  testWidgets('register', (tester) async {
    await _capture(tester, const RegisterScreen(), '12_register');
  });

  testWidgets('forgot password', (tester) async {
    await _capture(tester, const ForgotPasswordScreen(), '13_forgot');
  });

  testWidgets('forgot otp', (tester) async {
    final loc = lookupAppLocalizations(const Locale('ar'));
    await _capture(
      tester,
      const ForgotPasswordScreen(),
      '14_forgot_otp',
      afterPump: () async {
        await tester.enterText(
          find.byType(TextFormField).first,
          'student@university.edu',
        );
        await tester.tap(find.text(loc.sendCode));
        await tester.pumpAndSettle();
      },
    );
  });

  testWidgets('forgot new password', (tester) async {
    final loc = lookupAppLocalizations(const Locale('ar'));
    await _capture(
      tester,
      const ForgotPasswordScreen(),
      '15_forgot_new_password',
      afterPump: () async {
        await tester.enterText(
          find.byType(TextFormField).first,
          'student@university.edu',
        );
        await tester.tap(find.text(loc.sendCode));
        await tester.pumpAndSettle();
        final boxes = find.byType(TextFormField);
        for (var index = 0; index < 4; index++) {
          await tester.enterText(boxes.at(index), '${index + 1}');
          await tester.pump();
        }
        await tester.tap(find.text(loc.verifyCode));
        await tester.pumpAndSettle();
      },
    );
  });
}
