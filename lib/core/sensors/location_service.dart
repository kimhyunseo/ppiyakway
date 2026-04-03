import 'dart:async';
import 'package:geolocator/geolocator.dart';

/// 위치 기능(GPS)을 위한 기기 서비스 클래스
class LocationService {
  /// 현재 위치 정보를 끊임없이 관찰하는 스트림 생성
  Stream<Position> get positionStream => Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 5, // 5미터 이동할 때마다 업데이트
        ),
      );

  /// 위치 권한 요청 및 확인 로직 통합
  Future<bool> checkAndRequestPermissions() async {
    bool serviceEnabled;
    LocationPermission permission;

    // 기기의 위치 서비스 활성화 여부 확인
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    // 현재 앱의 권한 상태 확인
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // 권한이 영구적으로 거부된 상태면 설정 창으로 직접 이동 유도 필요
      return false;
    }

    return true;
  }

  /// 현재 단발성 위치 정보 가져오기
  Future<Position> getCurrentPosition() async {
    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );
  }
}
