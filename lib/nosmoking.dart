import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smoke Out - 금연',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F6F0),
        fontFamily: 'sans-serif',
      ),
      home: const NoSmokingScreen(),
    );
  }
}

class NoSmokingScreen extends StatefulWidget {
  const NoSmokingScreen({super.key});

  @override
  State<NoSmokingScreen> createState() => _NoSmokingScreenState();
}

class _NoSmokingScreenState extends State<NoSmokingScreen> {
  int _selectedUrge = 0; // 0: 약함, 1: 보통, 2: 강함

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F0),
      body: SizedBox.expand(
        child: Stack(
          children: [
            // 👉 1. 상단 우측 고양이와 완벽하게 어우러지는 배경 산 & 잎사귀 장식
            Positioned(
              top: 0,
              right: 0,
              child: CustomPaint(
                size: const Size(190, 130),
                painter: TopMountainPainter(),
              ),
            ),

            // 👉 2. 하단 명언 아래쪽 배경 산 & 풀 장식
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: CustomPaint(
                size: const Size(double.infinity, 180),
                painter: BottomMountainPainter(),
              ),
            ),

            // 메인 콘텐츠 영역
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // [상단 헤더 & 우측 고양이 캐릭터 자연스럽고 정교한 배치]
                                SizedBox(
                                  height: 90,
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(top: 8.0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: const [
                                                Icon(Icons.eco, color: Color(0xFF536841), size: 28),
                                                SizedBox(width: 6),
                                                Text(
                                                  '금연',
                                                  style: TextStyle(
                                                    fontSize: 26,
                                                    fontWeight: FontWeight.w800,
                                                    color: Color(0xFF2E3B23),
                                                    letterSpacing: -0.5,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 4),
                                            Row(
                                              children: const [
                                                Text(
                                                  '오늘도 금연을 이어가세요!',
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    color: Color(0xFF6B7B5E),
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                SizedBox(width: 4),
                                                Icon(Icons.eco, color: Color(0xFF6B7B5E), size: 14),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      // 👉 우측 상단 nosmoking_cat.png (산 위에 자연스럽게 안착되도록 위치 조정)
                                      Positioned(
                                        right: 5,
                                        top: -12,
                                        child: SizedBox(
                                          width: 95,
                                          height: 95,
                                          child: Image.asset(
                                            'assets/nosmoking_cat.png',
                                            fit: BoxFit.contain,
                                            errorBuilder: (context, error, stackTrace) {
                                              return const Icon(Icons.pets, color: Color(0xFF4A5D3F), size: 40);
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10),

                                // [메인 진한 초록색 진행률 카드]
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF4D633B),
                                    borderRadius: BorderRadius.circular(24),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(0xFF3B4E32).withOpacity(0.15),
                                        blurRadius: 12,
                                        offset: const Offset(0, 6),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              const SizedBox(
                                                width: 96,
                                                height: 96,
                                                child: CircularProgressIndicator(
                                                  value: 0.40,
                                                  strokeWidth: 5,
                                                  backgroundColor: Color(0xFF687E56),
                                                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFF2F5ED)),
                                                ),
                                              ),
                                              Container(
                                                width: 82,
                                                height: 82,
                                                decoration: const BoxDecoration(
                                                  color: Color(0xFF5D744A),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: ClipOval(
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(6.0),
                                                    child: Image.asset(
                                                      'assets/cat.png',
                                                      fit: BoxFit.contain,
                                                      errorBuilder: (context, error, stackTrace) {
                                                        return const Icon(Icons.pets, color: Colors.white, size: 36);
                                                      },
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(width: 24),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                                textBaseline: TextBaseline.alphabetic,
                                                children: const [
                                                  Text(
                                                    '12',
                                                    style: TextStyle(
                                                      fontSize: 44,
                                                      fontWeight: FontWeight.w800,
                                                      color: Colors.white,
                                                      height: 1.0,
                                                    ),
                                                  ),
                                                  SizedBox(width: 2),
                                                  Text(
                                                    '일째',
                                                    style: TextStyle(
                                                      fontSize: 22,
                                                      fontWeight: FontWeight.bold,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 6),
                                              const Text(
                                                '금연 중입니다',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  color: Color(0xFFDCE6D3),
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 22),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(10),
                                              child: const LinearProgressIndicator(
                                                value: 0.4,
                                                minHeight: 12,
                                                backgroundColor: Color(0xFF687E56),
                                                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFF2F5ED)),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 14),
                                          const Text(
                                            '목표의 40%',
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: Color(0xFFDCE6D3),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),

                                // [절약 금액 & 피한 담배 통계 카드]
                                Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(20),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.03),
                                              blurRadius: 8,
                                              offset: const Offset(0, 3),
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          children: [
                                            CustomPaint(
                                              size: const Size(34, 38),
                                              painter: CoinStackPainter(),
                                            ),
                                            const SizedBox(width: 12),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: const [
                                                Text(
                                                  '절약 금액',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Color(0xFF7A8472),
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  '36,000원',
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.w800,
                                                    color: Color(0xFF2E3B23),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(20),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.03),
                                              blurRadius: 8,
                                              offset: const Offset(0, 3),
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              width: 36,
                                              height: 36,
                                              decoration: BoxDecoration(
                                                color: const Color(0xFFFCEBE9),
                                                shape: BoxShape.circle,
                                                border: Border.all(color: const Color(0xFFE07A5F), width: 2),
                                              ),
                                              child: const Icon(
                                                Icons.smoke_free,
                                                color: Color(0xFFE07A5F),
                                                size: 20,
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: const [
                                                Text(
                                                  '피한 담배',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Color(0xFF7A8472),
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  '120개',
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.w800,
                                                    color: Color(0xFF2E3B23),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                // [오늘 흡연 욕구는 어땠나요? 카드]
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(24),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.03),
                                        blurRadius: 8,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        '오늘 흡연 욕구는 어땠나요?',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xFF2E3B23),
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                        children: [
                                          _buildUrgeCard(
                                            index: 0,
                                            label: '약함',
                                            faceColor: const Color(0xFF9AC174),
                                            ringColor: const Color(0xFFDCE9CE),
                                            cardBgColor: const Color(0xFFE9F0E1),
                                            expression: 'happy',
                                          ),
                                          _buildUrgeCard(
                                            index: 1,
                                            label: '보통',
                                            faceColor: const Color(0xFFF3D578),
                                            ringColor: const Color(0xFFFAF0CE),
                                            cardBgColor: const Color(0xFFFDF8E7),
                                            expression: 'neutral',
                                          ),
                                          _buildUrgeCard(
                                            index: 2,
                                            label: '강함',
                                            faceColor: const Color(0xFFE49E7D),
                                            ringColor: const Color(0xFFF6DDD1),
                                            cardBgColor: const Color(0xFFFBEDE7),
                                            expression: 'angry',
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 18),
                                      SizedBox(
                                        width: double.infinity,
                                        height: 52,
                                        child: ElevatedButton(
                                          onPressed: () {},
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(0xFF4D633B),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(26),
                                            ),
                                            elevation: 0,
                                          ),
                                          child: const Text(
                                            '+  흡연 욕구 기록하기',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            // [하단 명언 & 운동화 장식 영역]
                            Padding(
                              padding: const EdgeInsets.only(top: 24.0, bottom: 16.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Expanded(
                                    child: Text(
                                      '"지금의 작은 노력이\n더 건강한 내일을 만듭니다."',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 13,
                                        height: 1.5,
                                        color: Color(0xFF5A6B4F),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    child: const Icon(
                                      Icons.directions_run_rounded,
                                      color: Color(0xFF4D633B),
                                      size: 32,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUrgeCard({
    required int index,
    required String label,
    required Color faceColor,
    required Color ringColor,
    required Color cardBgColor,
    required String expression,
  }) {
    final bool isSelected = _selectedUrge == index;

    return GestureDetector(
      onTap: () => setState(() => _selectedUrge = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 84,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? cardBgColor : Colors.transparent,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: ringColor,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(6),
              child: CustomPaint(
                painter: EmojiFacePainter(
                  faceColor: faceColor,
                  expression: expression,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                color: isSelected ? const Color(0xFF2E3B23) : const Color(0xFF6B7B5E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 👉 쌓인 금화(Coin Stack) Painter
class CoinStackPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final shadowPaint = Paint()..color = const Color(0xFFD99B26);
    final topPaint = Paint()..color = const Color(0xFFF6C851);
    final rimPaint = Paint()
      ..color = const Color(0xFFE5A93B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    double w = size.width;
    double h = 9.0;

    for (int i = 2; i >= 0; i--) {
      double yOffset = i * 8.0 + 4.0;
      double xOffset = (i == 1) ? 2.0 : 0.0;

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(xOffset, yOffset + 2, w - 2, h),
          const Radius.circular(6),
        ),
        shadowPaint,
      );
      final topRect = Rect.fromLTWH(xOffset, yOffset, w - 2, h);
      canvas.drawOval(topRect, topPaint);
      canvas.drawOval(topRect, rimPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 👉 이모티콘 표정 Painter
class EmojiFacePainter extends CustomPainter {
  final Color faceColor;
  final String expression;

  EmojiFacePainter({required this.faceColor, required this.expression});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final facePaint = Paint()..color = faceColor;
    canvas.drawCircle(center, radius, facePaint);

    final featurePaint = Paint()
      ..color = const Color(0xFF3E4A2C)
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final eyeFillPaint = Paint()..color = const Color(0xFF3E4A2C);

    double eyeY = center.dy - radius * 0.18;
    double eyeOffsetX = radius * 0.32;

    canvas.drawCircle(Offset(center.dx - eyeOffsetX, eyeY), 2.3, eyeFillPaint);
    canvas.drawCircle(Offset(center.dx + eyeOffsetX, eyeY), 2.3, eyeFillPaint);

    if (expression == 'happy') {
      final mouthRect = Rect.fromCenter(
        center: Offset(center.dx, center.dy + radius * 0.1),
        width: radius * 0.65,
        height: radius * 0.5,
      );
      canvas.drawArc(mouthRect, 0.2, 2.74, false, featurePaint);
    } else if (expression == 'neutral') {
      canvas.drawLine(
        Offset(center.dx - radius * 0.26, center.dy + radius * 0.22),
        Offset(center.dx + radius * 0.26, center.dy + radius * 0.22),
        featurePaint,
      );
    } else {
      canvas.drawLine(
        Offset(center.dx - eyeOffsetX - 3, eyeY - 6),
        Offset(center.dx - eyeOffsetX + 3, eyeY - 3),
        featurePaint,
      );
      canvas.drawLine(
        Offset(center.dx + eyeOffsetX + 3, eyeY - 6),
        Offset(center.dx + eyeOffsetX - 3, eyeY - 3),
        featurePaint,
      );
      final sadRect = Rect.fromCenter(
        center: Offset(center.dx, center.dy + radius * 0.38),
        width: radius * 0.55,
        height: radius * 0.4,
      );
      canvas.drawArc(sadRect, 3.4, 2.6, false, featurePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 👉 상단 우측 고양이와 자연스럽게 어우러지는 배경 산 Painter
class TopMountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final mountainPaint = Paint()..color = const Color(0xFFE4ECE0);
    final path = Path()
      ..moveTo(0, size.height)
      ..quadraticBezierTo(size.width * 0.35, size.height * 0.15, size.width, size.height * 0.45)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(path, mountainPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 👉 하단 배경 산 Painter
class BottomMountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final backMountain = Paint()..color = const Color(0xFFE7EFE2);
    final path1 = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, size.height * 0.55)
      ..quadraticBezierTo(size.width * 0.28, size.height * 0.25, size.width * 0.65, size.height * 0.6)
      ..quadraticBezierTo(size.width * 0.85, size.height * 0.45, size.width, size.height * 0.5)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(path1, backMountain);

    final frontHill = Paint()..color = const Color(0xFFD9E5D2).withOpacity(0.75);
    final path2 = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, size.height * 0.72)
      ..quadraticBezierTo(size.width * 0.5, size.height * 0.55, size.width, size.height * 0.75)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(path2, frontHill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}