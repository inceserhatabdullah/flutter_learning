import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    tz.initializeTimeZones();

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    // 'settings' named parametresi kullanıldı
    await _notificationsPlugin.initialize(settings: initSettings);

    // Android 13+ bildirim izni
    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();

    // Android 12+ tam zamanlı alarm izni
    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestExactAlarmsPermission();
  }

  static Future<void> scheduleTimerNotification(DateTime endTime) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'timer_channel_id',
          'Zamanlayıcı Bildirimleri',
          channelDescription: 'Sayaç tamamlandığında bildirim gönderir',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: DarwinNotificationDetails(),
    );

    // Tüm parametreler named olarak ve güncel imzaya uygun verildi
    await _notificationsPlugin.zonedSchedule(
      id: 0,
      title: 'Zamanlayıcı',
      body: 'Süre tamamlandı',
      scheduledDate: tz.TZDateTime.from(endTime, tz.local),
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  static Future<void> cancelNotification() async {
    // 'id' named parametresi kullanıldı
    await _notificationsPlugin.cancel(id: 0);
  }
}
