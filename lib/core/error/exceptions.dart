/// 커스텀 Exception 파일
/// 앱 전역에서 발생하는 예외 클래스 정의
library;
/// Data Layer에서 발생하는 예외를 세분화하여 처리합니다.

class ServerException implements Exception {
  final String message;
  ServerException([this.message = '서버 접속 중 오류가 발생했습니다.']);
}

class CacheException implements Exception {}

class NoDataException implements Exception {
  final String message;
  NoDataException([this.message = 'C-ITS 신호 데이터가 없는 지역입니다.']);
}
