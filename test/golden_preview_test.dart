import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:uni_mate/core/app_theme.dart';
import 'package:uni_mate/data/app_data.dart';
import 'package:uni_mate/data/student_state.dart';
import 'package:uni_mate/l10n/generated/app_localizations.dart';
import 'package:uni_mate/screens/activation/activation_screen.dart';
import 'package:uni_mate/screens/announcements/announcements_screen.dart';
import 'package:uni_mate/screens/course_details/course_details_screen.dart';
import 'package:uni_mate/screens/courses/courses_screen.dart';
import 'package:uni_mate/screens/forgot_password/forgot_password_screen.dart';
import 'package:uni_mate/screens/grades/grades_screen.dart';
import 'package:uni_mate/screens/home/home_screen.dart';
import 'package:uni_mate/screens/login/login_screen.dart';
import 'package:uni_mate/screens/profile/profile_screen.dart';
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

Widget _wrap(Widget child, {StudentState? state}) {
  return ChangeNotifierProvider<StudentState>.value(
    value: state ?? AppData.demoState(),
    child: MaterialApp(
      locale: const Locale('ar'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: child,
    ),
  );
}

Future<void> _capture(
  WidgetTester tester,
  Widget child,
  String name, {
  StudentState? state,
  Future<void> Function()? afterPump,
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(_wrap(child, state: state));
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
  // Freeze the demo clock so relative times and "today" never change the pixels.
  AppData.debugNow = DateTime(2026, 12, 8, 22, 30);
  setUpAll(_loadFonts);

  testWidgets('home', (tester) async {
    // Fixed clock: the greeting and date would otherwise change the pixels
    // depending on whether the suite runs in the morning or the evening.
    await _capture(
      tester,
      HomeScreen(now: DateTime(2026, 12, 8, 9, 30)),
      '01_home',
    );
  });

  testWidgets('announcements', (tester) async {
    await _capture(
      tester,
      AnnouncementsScreen(now: AppData.debugNow),
      '02_announcements',
    );
  });

  testWidgets('schedule', (tester) async {
    await _capture(
      tester,
      ScheduleScreen(now: AppData.debugNow),
      '03_schedule',
    );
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

  testWidgets('grades', (tester) async {
    await _capture(tester, const GradesScreen(), '06_grades');
  });

  testWidgets('my result', (tester) async {
    await _capture(tester, const ResultScreen(), '07_my_result');
  });

  testWidgets('profile', (tester) async {
    await _capture(tester, const ProfileScreen(), '08_profile');
  });

  testWidgets('login', (tester) async {
    await _capture(tester, const LoginScreen(), '09_login');
  });

  testWidgets('activation', (tester) async {
    await _capture(tester, const ActivationScreen(), '10_activation');
  });

  testWidgets('forgot password', (tester) async {
    await _capture(tester, const ForgotPasswordScreen(), '11_forgot');
  });

  testWidgets('forgot otp', (tester) async {
    final loc = lookupAppLocalizations(const Locale('ar'));
    await _capture(
      tester,
      const ForgotPasswordScreen(),
      '12_forgot_otp',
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
      '13_forgot_new_password',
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
