import 'package:flutter/material.dart';

class ChickCharacterWidget extends StatelessWidget {
  final bool isWalking;

  const ChickCharacterWidget({
    super.key,
    this.isWalking = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        color: Colors.yellow[100],
        shape: BoxShape.circle,
        border: Border.all(color: Colors.yellow[600]!, width: 4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 임시 삐약이 아이콘
          Icon(
            isWalking ? Icons.directions_walk : Icons.cruelty_free,
            size: 100,
            color: Colors.orange,
          ),
          
          // 실시간으로 이미지가 준비되면 Lottie.asset 이나 Image.asset으로 교체할 자리
          Positioned(
            bottom: 20,
            child: Text(
              isWalking ? '걷는 중...' : '대기 중...',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
