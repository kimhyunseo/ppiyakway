import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/guardian_monitor_provider.dart';
import '../widgets/guardian_status_card.dart';
import '../widgets/safety_score_chart.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. 실시간 자녀 상태 데이터 구독
    final guardianStatusAsync = ref.watch(guardianMonitorProvider);
    // 2. 주간 안전 지수 데이터 구독
    final scoreHistory = ref.watch(safetyScoreHistoryProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // 럭셔리한 회색 톤 배경
      appBar: AppBar(
        title: const Text(
          '삐약웨이 대시보드',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_active_outlined),
            onPressed: () {},
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 섹션 1: 실시간 상태
              Row(
                children: [
                  const Text(
                    '실시간 자녀 상태',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  Text(
                    'LIVE',
                    style: TextStyle(
                      color: Colors.redAccent,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              
              guardianStatusAsync.when(
                data: (status) => GuardianStatusCard(status: status),
                error: (err, stack) => Container(
                  padding: const EdgeInsets.all(20),
                  color: Colors.red[50],
                  child: Text('데이터 연결 오류: $err'),
                ),
                loading: () => const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40.0),
                    child: CircularProgressIndicator(),
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
              
              // 섹션 2: 주간 통계
              SafetyScoreChart(history: scoreHistory),
              
              const SizedBox(height: 30),
              
              // 섹션 3: 빠른 메뉴
              const Text(
                '빠른 관리',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                childAspectRatio: 1.5,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [
                  _buildQuickMenu(
                    icon: Icons.map_outlined,
                    label: '안전 지도',
                    color: Colors.blueAccent,
                  ),
                  _buildQuickMenu(
                    icon: Icons.history_rounded,
                    label: '이동 경로',
                    color: Colors.orangeAccent,
                  ),
                  _buildQuickMenu(
                    icon: Icons.settings_outlined,
                    label: '알림 설정',
                    color: Colors.purpleAccent,
                  ),
                  _buildQuickMenu(
                    icon: Icons.phone_callback_rounded,
                    label: '아이와 통화',
                    color: Colors.greenAccent,
                  ),
                ],
              ),
              const SizedBox(height: 100), // 하단 여백
            ],
          ),
        ),
      ),
      // 하단 네비게이션 바 (예시)
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_rounded), label: '대시보드'),
          BottomNavigationBarItem(icon: Icon(Icons.location_on_outlined), label: '지도'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: '마이'),
        ],
        currentIndex: 0,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
      ),
    );
  }

  Widget _buildQuickMenu({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
