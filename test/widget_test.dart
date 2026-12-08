import 'package:flutter/material.dart';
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
import 'package:uni_mate/screens/grades/grades_screen.dart';
import 'package:uni_mate/screens/home/home_screen.dart';
import 'package:uni_mate/screens/layout/main_layout.dart';
import 'package:uni_mate/screens/login/login_screen.dart';
import 'package:uni_mate/screens/result/result_screen.dart';
import 'package:uni_mate/screens/splash/splash_screen.dart';
import 'package:uni_mate/widgets/app_bell_button.dart';
import 'package:uni_mate/widgets/custom_button.dart';

Widget _wrap(
  Widget child, {
  Locale locale = const Locale('en'),
  StudentState? state,
}) {
  return ChangeNotifierProvider<StudentState>.value(
    value: state ?? AppData.demoState(),
    child: MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.lightTheme,
      home: child,
    ),
  );
}

void main() {
  testWidgets('login screen shows localized Arabic labels', (tester) async {
    final loc = lookupAppLocalizations(const Locale('ar'));
    await tester.pumpWidget(
      _wrap(const LoginScreen(), locale: const Locale('ar')),
    );

    expect(find.text(loc.welcomeBack), findsOneWidget);
    expect(find.text(loc.loginIdentifierLabel), findsOneWidget);
    expect(find.text(loc.passwordLabel), findsOneWidget);
    expect(find.text(loc.signIn), findsWidgets);
    expect(find.text(loc.activateAccount), findsOneWidget);
  });

  testWidgets('login screen renders English labels', (tester) async {
    await tester.pumpWidget(_wrap(const LoginScreen()));

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Email or university number'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Sign In'), findsWidgets);
  });

  testWidgets('activation screen replaces self registration', (tester) async {
    final loc = lookupAppLocalizations(const Locale('ar'));
    await tester.pumpWidget(
      _wrap(const ActivationScreen(), locale: const Locale('ar')),
    );

    expect(find.text(loc.activateTitle), findsWidgets);
    expect(find.text(loc.studentIdLabel), findsOneWidget);
    expect(find.text(loc.contactLabel), findsOneWidget);
  });

  testWidgets('splash boots without notifying during build', (tester) async {
    await tester.pumpWidget(_wrap(const SplashScreen(), state: StudentState()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('course search filters the list', (tester) async {
    await tester.pumpWidget(_wrap(const CoursesScreen()));

    expect(find.text('Web Development'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Database');
    await tester.pump();

    expect(find.text('Database Management'), findsOneWidget);
    expect(find.text('Web Development'), findsNothing);
  });

  testWidgets('announcement priority filter hides other categories', (
    tester,
  ) async {
    await tester.pumpWidget(_wrap(const AnnouncementsScreen()));
    await tester.pump();

    expect(find.text('Database lecture postponed'), findsOneWidget);

    await tester.tap(find.text('Important').first);
    await tester.pumpAndSettle();

    expect(find.text('Database lecture postponed'), findsOneWidget);
    expect(find.text('National Day holiday'), findsNothing);
  });

  testWidgets('bell icon opens the announcements screen', (tester) async {
    await tester.pumpWidget(_wrap(const MainLayout()));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.notifications_none_rounded).first);
    await tester.pumpAndSettle();

    expect(find.text('Announcements'), findsOneWidget);
  });

  testWidgets('bell badge shows the unread announcement count', (tester) async {
    final state = AppData.demoState();
    await tester.pumpWidget(_wrap(const HomeScreen(), state: state));
    await tester.pumpAndSettle();

    expect(state.unreadAnnouncements, greaterThan(0));
    expect(
      find.descendant(
        of: find.byType(AppBellButton),
        matching: find.text('${state.unreadAnnouncements}'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('reading every announcement hides the bell badge', (
    tester,
  ) async {
    final state = AppData.demoState();
    await tester.pumpWidget(_wrap(const HomeScreen(), state: state));
    await tester.pumpAndSettle();

    for (final announcement in state.announcements.where(
      (item) => item.isNew,
    )) {
      await state.markAnnouncementRead(announcement);
    }
    await tester.pumpAndSettle();

    expect(state.unreadAnnouncements, 0);
    expect(find.byType(AppBellButton), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AppBellButton),
        matching: find.byType(Text),
      ),
      findsNothing,
    );
  });

  test('refreshLive is a no-op without a signed-in repository', () async {
    final state = StudentState();

    await state.refreshLive();

    expect(state.dashboardStatus, LoadStatus.idle);
    expect(state.announcementsStatus, LoadStatus.idle);
  });

  testWidgets('custom button fires its callback', (tester) async {
    var tapped = false;

    await tester.pumpWidget(
      _wrap(
        Center(
          child: CustomButton(label: 'Test', onPressed: () => tapped = true),
        ),
      ),
    );

    await tester.tap(find.text('Test'));
    expect(tapped, isTrue);
  });

  test('theme uses the brand orange as its primary color', () {
    expect(AppTheme.lightTheme.colorScheme.primary, AppTheme.warmOrange);
    expect(AppTheme.darkTheme.colorScheme.primary, AppTheme.orangeLight);
    expect(AppTheme.lightTheme.useMaterial3, isTrue);
  });

  test('demo data is internally consistent', () {
    expect(AppData.courses, isNotEmpty);
    expect(AppData.newAnnouncementsCount, greaterThan(0));

    for (final course in AppData.courses) {
      expect(
        AppData.lecturesForCourse(course.code),
        isNotEmpty,
        reason: '${course.code} has no lectures',
      );
    }

    for (final result in AppData.results) {
      expect(
        AppData.courses.any((course) => course.code == result.courseCode),
        isTrue,
        reason: '${result.courseCode} has a result but no course',
      );
    }

    for (final grade in AppData.gradesForSemester(0)) {
      expect(
        AppData.courses.any((course) => course.code == grade.courseCode),
        isTrue,
        reason: '${grade.courseCode} has a grade but no course',
      );
    }
  });

  testWidgets('screens stay responsive on small phones and tablets', (
    tester,
  ) async {
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final size in const <Size>[Size(320, 640), Size(768, 1024)]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;

      await tester.pumpWidget(_wrap(const MainLayout()));
      await tester.pumpAndSettle();

      await tester.pumpWidget(_wrap(const AnnouncementsScreen()));
      await tester.pumpAndSettle();

      await tester.pumpWidget(
        _wrap(CourseDetailsScreen(course: AppData.courses.first)),
      );
      await tester.pumpAndSettle();

      await tester.pumpWidget(_wrap(const GradesScreen()));
      await tester.pumpAndSettle();

      await tester.pumpWidget(_wrap(const ResultScreen()));
      await tester.pumpAndSettle();

      final loc = lookupAppLocalizations(const Locale('en'));
      expect(find.text(loc.myResult), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
    }
  });
}
