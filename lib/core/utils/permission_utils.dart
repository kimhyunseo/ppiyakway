import 'package:permission_handler/permission_handler.dart';

class PermissionUtils {
  /// 앱 구동에 필수적인 권한들을 요청합니다.
  static Future<bool> requestAllPermissions() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.locationWhenInUse,
      Permission.notification,
      Permission.sensors,
      Permission.activityRecognition,
    ].request();

    // 모든 필수 권한이 허용되었는지 확인
    bool allGranted = statuses.values.every((status) => status.isGranted);
    
    // 백그라운드 위치 권한은 별도로 요청 (필요 시)
    if (await Permission.locationWhenInUse.isGranted) {
      await Permission.locationAlways.request();
    }

    return allGranted;
  }

  /// 특정 권한의 허용 상태를 확인합니다.
  static Future<bool> isNotificationGranted() async {
    return await Permission.notification.isGranted;
  }
}
