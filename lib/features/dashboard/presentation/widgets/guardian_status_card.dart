import 'package:flutter/material.dart';
import '../../data/models/guardian_status_model.dart';

class GuardianStatusCard extends StatelessWidget {
  final GuardianStatusModel status;

  const GuardianStatusCard({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    // 위험도에 따른 테마 색상 결정
    final isDanger = status.riskLevel >= 0.6;
    final themeColor = isDanger ? Colors.redAccent : Colors.green[600]!;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: themeColor.withValues(alpha: 0.1),
            blurRadius: 20,
            spreadRadius: 5,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: themeColor.withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 상단: 이름 및 배터리
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: themeColor.withValues(alpha: 0.1),
                    child: Icon(Icons.child_care_rounded, color: themeColor),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    status.childName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(
                    status.batteryLevel > 20 ? Icons.battery_5_bar : Icons.battery_alert,
                    size: 20,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${status.batteryLevel}%',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // 중앙: 상태 문구 및 위험 지수 바
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '현재 상태',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    status.currentStatus,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: themeColor,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: themeColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Text('안전 지수', style: TextStyle(fontSize: 11)),
                    Text(
                      '${((1.0 - status.riskLevel) * 100).toInt()}',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: themeColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // 하단: 위치 정보
          Row(
            children: [
              const Icon(Icons.location_on_rounded, color: Colors.blueAccent, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  status.currentCrossroadName ?? '이동 중...',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                '${status.lastUpdatedAt.hour}:${status.lastUpdatedAt.minute} 업데이트',
                style: TextStyle(fontSize: 12, color: Colors.grey[500]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
