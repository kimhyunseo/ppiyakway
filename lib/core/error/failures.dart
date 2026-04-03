/// Clean Architecture의 Domain 계층에서/// 도메인 레이어에서 발생하는 실패(Failure) 정의
library;
/// Exception을 Catch하여 Failure로 변환하여 사용합니다.

abstract class Failure {
  final String message;
  const Failure(this.message);
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = '네트워크 연결이 불안정합니다.']);
}

class NoDataFailure extends Failure {
  const NoDataFailure(super.message);
}
