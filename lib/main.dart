import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/api_client.dart';
import 'core/app_settings.dart';
import 'core/app_theme.dart';
import 'core/push_service.dart';
import 'core/token_store.dart';
import 'data/api_repository.dart';
import 'data/student_state.dart';
import 'l10n/generated/app_localizations.dart';
import 'screens/login/login_screen.dart';
import 'screens/splash/splash_screen.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Best effort: the app still runs when Firebase is not available.
  await PushService.instance.initialize();

  final client = ApiClient(tokenStore: TokenStore());
  final appState = StudentState(repository: ApiRepository(client));

  client.setUnauthorizedHandler(() {
    appState.handleUnauthorized();
    navigatorKey.currentState?.pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (context) => const LoginScreen()),
      (Route<dynamic> route) => false,
    );
  });

  runApp(UniMateApp(state: appState));
}

class UniMateApp extends StatelessWidget {
  const UniMateApp({super.key, required this.state});

  final StudentState state;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<StudentState>.value(
      value: state,
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: themeNotifier,
        builder: (context, currentMode, child) {
          return ValueListenableBuilder<Locale>(
            valueListenable: localeNotifier,
            builder: (context, currentLocale, child) {
              return MaterialApp(
                navigatorKey: navigatorKey,
                onGenerateTitle: (context) =>
                    AppLocalizations.of(context)!.appName,
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: currentMode,
                locale: currentLocale,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: const SplashScreen(),
              );
            },
          );
        },
      ),
    );
  }
}
