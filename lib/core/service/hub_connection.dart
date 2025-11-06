import 'dart:io';

import 'package:http/io_client.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:signalr_core/signalr_core.dart';
import 'package:squeak_social/core/service/service_locator.dart';


import '../network/end-points.dart';
import 'notifi_service.dart';

class MyAppNotifications {
  Future<void> initPlatformDartServer() async {
    Future<String> tokenKey() async {
      return '${sl<SharedPreferences>().getString('token')}';
    }

    final connection = HubConnectionBuilder()
        .withUrl(
          '$baseApiUrl/notificationhub',
          HttpConnectionOptions(
            logging: (level, message) => print(message),
            accessTokenFactory: tokenKey,
            client: IOClient(
              HttpClient()
                ..badCertificateCallback = (
                  x,
                  y,
                  z,
                ) =>
                    true,
            ),
            logMessageContent: true,
            withCredentials: true,
          ),
        )
        .withAutomaticReconnect()
        .build();

    await connection.start();

    connection.onclose((exception) {
      initPlatformDartServer();
    });
    connection.onreconnecting((exception) {
      print(exception);
    });
    connection.on(
      "ReceiveNotification",
      (arguments) {
        print('************${arguments![0]}*********');
        print('************${arguments[1]}*********');
        print('************${arguments[2]}*********');
        scheduleMarchNotification(
          title: arguments[0],
          body: arguments[2],
        );
      },
    );
  }
}
