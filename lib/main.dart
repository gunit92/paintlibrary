import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/utils/state_logger.dart';

import 'firebase_options.dart';
import 'my_app.dart';

class FCMService {
  static FirebaseMessaging? messaging;

  static Future<void> initializeFirebase() async {

    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);


    FCMService.messaging=FirebaseMessaging.instance;
    // FlutterError.onError = (errorDetails) {
    //   FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    // };
    // // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
    // PlatformDispatcher.instance.onError = (error, stack) {
    //   FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    //   return true;
    // };

  }
  static FlutterLocalNotificationsPlugin _localNotificationPlugin = FlutterLocalNotificationsPlugin();

  static Future<void> initializeLocalNotifi() async{
    final DarwinInitializationSettings initializationSettingsDarwin = DarwinInitializationSettings();

    final InitializationSettings _InitializeSettings = InitializationSettings(
        android: AndroidInitializationSettings("@mipmap/launcher_icon"),
        iOS: initializationSettingsDarwin
    );

    await _localNotificationPlugin.initialize(_InitializeSettings);
    NotificationSettings settings = await messaging!.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    print('User granted permission: ${settings.authorizationStatus}');

  }
  static NotificationDetails platformChannels=NotificationDetails(
      android: AndroidNotificationDetails(
        "channel_id","channel_name",priority: Priority.high,
        importance: Importance.max,
        icon:'@mipmap/launcher_icon',
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        // Present an alert when the notification is displayed and the application is in the foreground (only from iOS 10 onwards)
        presentBadge: true,
        // Present the badge number when the notification is displayed and the application is in the foreground (only from iOS 10 onwards)
        presentSound: true,
        // Play a sound when the notification is displayed and the application is in the foreground (only from iOS 10 onwards)
        badgeNumber: 0, // The application's icon badge number)
      )

  );


  static Future<void> onMessage() async {
    await FirebaseMessaging.instance.getInitialMessage();
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      await FCMService._localNotificationPlugin.show(
        1, message.notification!.title, message.notification!.body,
        FCMService.platformChannels,

      );
    });
  }


  static Future<void> onBackgroundMsg() async{
    await  FCMService._getFMInstance().getInitialMessage();
    FirebaseMessaging.onBackgroundMessage(FCMService._messageHandler);
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      print("FirebaseMessaging.instance.getInitialMessage");
    });


    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("FirebaseMessaging.omessage.getInitialMessage");

    });
  }

  static Future<void> _messageHandler(RemoteMessage message) async {
    print('background message ${message.notification!.body}');
  }
  static FirebaseMessaging _getFMInstance()  {
    if(FCMService.messaging==null){
      return FirebaseMessaging.instance;
    }
    else
    {
      return FCMService.messaging!;
    }
  }
}
Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.dark,
      statusBarColor: Colors.transparent
  ));

  // await FCMService.initializeFirebase();
  // await FCMService.initializeLocalNotifi();
  // await FCMService.onBackgroundMsg();
  // await FCMService.onMessage();
  runApp(const ProviderScope(
      observers: [StateLogger()],
      child: MyApp()));
}