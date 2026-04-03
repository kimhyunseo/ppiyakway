import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../guardian/presentation/pages/guardian_main_page.dart';

class ChildLinkPage extends StatefulWidget {
  const ChildLinkPage({super.key});

  @override
  State<ChildLinkPage> createState() => _ChildLinkPageState();
}

class _ChildLinkPageState extends State<ChildLinkPage> {
  late String _linkCode;

  @override
  void initState() {
    super.initState();
    _linkCode = _generateRandomCode();
  }

  String _generateRandomCode() {
    final random = Random();
    return (100000 + random.nextInt(900000)).toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[50]!,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '부모님과 연결할게요!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                '아래의 숫자를 부모님께 보여주세요.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.yellow[700]!.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Text(
                  _formatCode(_linkCode),
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 8,
                    color: Colors.yellow[800],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                height: 150,
                child: Lottie.network(
                  'https://assets9.lottiefiles.com/packages/lf20_at6p7uzv.json',
                  errorBuilder: (context, error, stackTrace) => 
                      const Icon(Icons.hourglass_empty, size: 60, color: Colors.orange),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                '부모님이 코드를 입력하면\n자동으로 시작돼요!',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black45),
              ),
              const SizedBox(height: 40),
              TextButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const GuardianMainPage()),
                    (route) => false,
                  );
                },
                child: const Text('임시: 바로 시작하기 (테스트용)'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatCode(String code) {
    if (code.length != 6) return code;
    return '${code.substring(0, 3)} ${code.substring(3)}';
  }
}
