import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:squeak_social/core/main_basic/main_basic.dart';

import 'core/service/service_locator.dart';
import 'core/utils/style/theme_manager.dart';
import 'feature/authentication/presentation/screens/login.dart';
import 'feature/authentication/presentation/screens/on_boarding.dart';
import 'generated/l10n.dart';

Future<void> main() async {
  mainBasic();

  Widget widget = const OnBoardingScreen();
  bool splashCache = sl<SharedPreferences>().getBool('splashCache') ?? false;
  String token = sl<SharedPreferences>().getString('token') ?? '';

  if (splashCache) {
    if (token == '') {
      widget = const Scaffold();
    } else {
      widget = const LoginScreen();
    }
  }
  runApp(
    MyApp(
      startWidget: widget,
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({
    super.key,
    required this.startWidget,
  });
  Widget startWidget;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      locale: const Locale('en'),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      darkTheme: getApplicationDarkTheme(),
      theme: getApplicationLightTheme(),
      home: startWidget,
    );
  }
}
