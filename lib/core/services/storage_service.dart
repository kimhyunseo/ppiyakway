import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static late SharedPreferences _prefs;

  static Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // 역할 저장 (parent, child)
  static Future<void> setRole(String role) async {
    await _prefs.setString('user_role', role);
  }

  // 역할 불러오기
  static String? getRole() {
    return _prefs.getString('user_role');
  }

  // 연결된 상대방 ID 저장
  static Future<void> setLinkedId(String id) async {
    await _prefs.setString('linked_id', id);
  }

  static String? getLinkedId() {
    return _prefs.getString('linked_id');
  }

  // 로그아웃/초기화 시 사용
  static Future<void> clearAll() async {
    await _prefs.clear();
  }
}
