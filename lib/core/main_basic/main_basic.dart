import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../network/dio.dart';
import '../network/observer.dart';
import '../service/notifi_service.dart';
import '../service/service_locator.dart';
class PostHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}


bool isArabic() {
  return Intl.getCurrentLocale() == 'ar';
}

Future<void> mainBasic() async {

  WidgetsFlutterBinding.ensureInitialized();
  await ServiceLocator().init();
  Bloc.observer =  MyBlocObserver();
  DioFinalHelper.init();
  await initNotifications();

  HttpOverrides.global = new PostHttpOverrides();
}