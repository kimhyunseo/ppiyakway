import 'package:flutter/material.dart';

class SignalOverlayWidget extends StatelessWidget {
  final bool isGreen;
  final int remainingSeconds;

  const SignalOverlayWidget({
    super.key,
    required this.isGreen,
    required this.remainingSeconds,
  });

  @override
  Widget build(BuildContext context) {
    final Color signalColor = isGreen ? Colors.green : Colors.red;
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: signalColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: signalColor, width: 5),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 신호 아이콘 임시 배치
          Icon(
            isGreen ? Icons.traffic : Icons.block,
            size: 150,
            color: signalColor,
          ),
          
          const SizedBox(height: 20),
          
          Text(
            isGreen ? '건너가요!' : '기다려요!',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: signalColor,
            ),
          ),
          
          const SizedBox(height: 10),
          
          // 실시간 타이머 자리
          Text(
            '$remainingSeconds초',
            style: TextStyle(
              fontSize: 60,
              fontWeight: FontWeight.w900,
              color: signalColor,
            ),
          ),
        ],
      ),
    );
  }
}
