import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ppiyakway/core/services/storage_service.dart';
import '../../domain/entities/user_role.dart';

part 'auth_provider.g.dart';

@Riverpod(keepAlive: true)
class Auth extends _$Auth {
  @override
  UserRole? build() {
    // 초기화 시 저장된 역할을 불러옴
    final savedRole = StorageService.getRole();
    return UserRole.fromString(savedRole);
  }

  // 역할 선택 및 저장
  Future<void> setRole(UserRole role) async {
    await StorageService.setRole(role.toString());
    state = role;
  }

  // 연결 해제 (로그아웃 등)
  Future<void> logout() async {
    await StorageService.clearAll();
    state = null;
  }
}

// ---------------------------------------------------------
// 연결 코드 및 링크 상태 관리를 위한 임시 Provider (RTDB 연동 전)
// ---------------------------------------------------------
@riverpod
class LinkStatus extends _$LinkStatus {
  @override
  bool build() {
    final linkedId = StorageService.getLinkedId();
    return linkedId != null;
  }

  void markAsLinked(String id) {
    StorageService.setLinkedId(id);
    state = true;
  }
}
