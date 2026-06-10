import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '../controllers/settings_controller.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    tz.initializeTimeZones();

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
    );

    await _notifications.initialize(settings: settings);

    await _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();

    await _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestExactAlarmsPermission();

    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'task_channel',

      'Task Reminders',

      description: 'Notifications for task reminders',

      importance: Importance.max,

      playSound: true,

      enableVibration: true,
    );

    await _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }

  static Future<void> scheduleNotification({
    required int id,

    required String title,

    required String body,

    required DateTime scheduledDate,
  }) async {
    final SettingsController settings = Get.find<SettingsController>();

    if (!settings.notificationsEnabled.value) {
      return;
    }

    Duration reminderOffset = Duration.zero;

    switch (settings.reminderTiming.value) {
      case "At time":
        reminderOffset = Duration.zero;
        break;

      case "5 min before":
        reminderOffset = const Duration(minutes: 5);
        break;

      case "15 min before":
        reminderOffset = const Duration(minutes: 15);
        break;

      case "30 min before":
        reminderOffset = const Duration(minutes: 30);
        break;

      case "1 hour before":
        reminderOffset = const Duration(hours: 1);
        break;
    }

    final DateTime reminderTime = scheduledDate.subtract(reminderOffset);

    final DateTime finalTime = reminderTime.isBefore(DateTime.now())
        ? DateTime.now().add(const Duration(seconds: 5))
        : reminderTime;

    await _notifications.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: tz.TZDateTime.from(finalTime, tz.local),

      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          'task_channel',
          'Task Reminders',
          channelDescription: 'Notifications for task reminders',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          enableVibration: true,
          enableLights: true,
          visibility: NotificationVisibility.public,
        ),
      ),

      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }
}
