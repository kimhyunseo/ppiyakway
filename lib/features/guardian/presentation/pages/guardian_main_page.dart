import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/geofence_provider.dart';
import '../providers/signal_timer_notifier.dart';
import '../providers/risk_provider.dart';
import '../widgets/chick_character_widget.dart';
import '../widgets/signal_overlay_widget.dart';
import 'danger_alert_page.dart';

class GuardianMainPage extends ConsumerWidget {
  const GuardianMainPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. 지오펜싱 상태 구독 (횡단보도 접근 여부)
    final geofenceState = ref.watch(geofenceDetectorProvider);
    
    // 2. 실시간 신호 데이터 구독 (교차로 진입 시 1초마다 갱신됨)
    final signalStateAsync = ref.watch(signalTimerProvider);

    // 3. 실시간 위험도(Risk R) 상태 구독
    final isDanger = ref.watch(isDangerStatusProvider);
    final riskLevel = ref.watch(currentRiskLevelProvider);

    // 위험 상태 감지 시 경고 페이지로 이동
    if (isDanger) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // 중복 이동 방지를 위해 현재 route 확인 로직이 필요할 수 있으나 우선 단순 구현
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const DangerAlertPage()),
        );
      });
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: geofenceState.fold(
              // [상태 A] 일반 산책 모드
              () => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const ChickCharacterWidget(isWalking: true),
                  const SizedBox(height: 40),
                  const Text(
                    '삐약이가 길을 찾고 있어요!',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '지도를 보며 안전하게 걸어가요.',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                ],
              ),
              
              // [상태 B] 교차로(횡단보도) 근처일 때
              (crossroad) => signalStateAsync.when(
                data: (signal) => Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '[ ${crossroad.name} ]',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '횡단보도에 가까워졌어요!',
                      style: TextStyle(fontSize: 18, color: Colors.blue),
                    ),
                    const SizedBox(height: 30),
                    
                    if (signal != null)
                      SignalOverlayWidget(
                        isGreen: signal.pedestrianStatus == '녹색',
                        remainingSeconds: signal.pedestrianRemaining,
                      )
                    else
                      const CircularProgressIndicator(),
                    
                    const SizedBox(height: 30),
                    const ChickCharacterWidget(isWalking: false),
                    
                    const SizedBox(height: 20),
                    
                    // 실시간 위험도 수치 표시
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '현재 위험도: ${(riskLevel * 100).toStringAsFixed(1)}%',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: riskLevel >= 0.6 ? Colors.red : Colors.blue,
                        ),
                      ),
                    ),
                  ],
                ),
                loading: () => const CircularProgressIndicator(),
                error: (err, stack) => Text('오류 발생: $err'),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const DangerAlertPage()),
          );
        },
        label: const Text('경고 테스트'),
        icon: const Icon(Icons.warning),
        backgroundColor: Colors.orange,
      ),
    );
  }
}
