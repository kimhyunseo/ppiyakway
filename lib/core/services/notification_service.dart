import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:vibration/vibration.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static const String channelId = 'ppiyak_alert_channel';
  static const String channelName = '삐약웨이 긴급 알림';
  static const String channelDescription = '횡단보도 위험 상황 시 발생하는 긴급 경고 알림입니다.';

  /// 알림 서비스 초기화
  static Future<void> initialize() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _notificationsPlugin.initialize(
      settings: initializationSettings,
    );
  }

  /// 긴급 경고 알림 전송 (진동 포함)
  static Future<void> showDangerAlert({String? title, String? body}) async {
    // 1. 커스텀 진동 패턴 (0.5초 진동 - 0.2초 휴식 - 1초 진동)
    final hasVibrator = await Vibration.hasVibrator();
    if (hasVibrator == true) {
      Vibration.vibrate(pattern: [500, 200, 1000]);
    }

    // 2. 로컬 알림 전송
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.max,
      priority: Priority.high,
      showWhen: true,
      enableVibration: true,
      playSound: true,
      // 긴급 경고를 위한 빨간색 알림
      color: Color(0xFFFF0000),
      fullScreenIntent: true,
    );

    const NotificationDetails generalDetails = NotificationDetails(
      android: androidDetails,
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );

    await _notificationsPlugin.show(
      id: DateTime.now().millisecond, // 고유 ID
      title: title ?? '⚠️ 앞을 보세요!',
      body: body ?? '횡단보도 근처에서는 스마트폰 사용이 위험해요!',
      notificationDetails: generalDetails,
    );
  }
}
