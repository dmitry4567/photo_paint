// data/datasources/local/notification_local_datasource.dart
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

abstract class NotificationLocalDataSource {
  NotificationDetails notificationDetails();
  Future<void> showNotification({int id = 0, String? title, String? body});
  Future<void> cancelNotification(int id);
  Future<void> initialize();
}

class NotificationLocalDataSourceImpl implements NotificationLocalDataSource {
  final FlutterLocalNotificationsPlugin notificationsPlugin;

  NotificationLocalDataSourceImpl({required this.notificationsPlugin});

  @override
  NotificationDetails notificationDetails() {
    return const NotificationDetails(iOS: DarwinNotificationDetails());
  }

  @override
  Future<void> initialize() async {
    const initSettingsIOS = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(iOS: initSettingsIOS);

    await notificationsPlugin.initialize(initSettings);
  }

  @override
  Future<void> showNotification({
    int id = 0,
    String? title,
    String? body,
  }) async {
    await notificationsPlugin.show(id, title, body, notificationDetails());
  }

  @override
  Future<void> cancelNotification(int id) async {
    await notificationsPlugin.cancel(id);
  }
}
