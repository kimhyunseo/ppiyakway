import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/services/notification_service.dart';
import 'core/services/storage_service.dart';
import 'core/utils/permission_utils.dart';
import 'features/auth/domain/entities/user_role.dart';
import 'features/auth/presentation/pages/role_selection_page.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/dashboard/presentation/pages/dashboard_page.dart';
import 'features/guardian/presentation/pages/guardian_main_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. 저장소 서비스 초기화
  await StorageService.initialize();

  // 2. 알림 서비스 초기화
  await NotificationService.initialize();

  // 3. 필수 권한 요청
  await PermissionUtils.requestAllPermissions();

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 현재 로그인된 역할 상태를 감시
    final userRole = ref.watch(authProvider);

    return MaterialApp(
      title: '삐약웨이',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.yellow,
          primary: Colors.yellow[700],
          secondary: Colors.orange,
        ),
        textTheme: GoogleFonts.outfitTextTheme(),
        useMaterial3: true,
      ),
      // 역할에 따라 홈 화면 결정
      home: _getHomeWidget(userRole),
    );
  }

  Widget _getHomeWidget(UserRole? role) {
    if (role == null) {
      return const RoleSelectionPage();
    }
    
    switch (role) {
      case UserRole.parent:
        return const DashboardPage();
      case UserRole.child:
        return const GuardianMainPage();
    }
  }
}
