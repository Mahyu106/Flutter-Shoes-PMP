import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _bgController;
  late AnimationController _logoController;
  late AnimationController _textController;
  late AnimationController _lineController;
  late AnimationController _glowController;

  late Animation<double> _bgScale;
  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;
  late Animation<Offset> _logoSlide;
  late Animation<double> _textOpacity;
  late Animation<Offset> _textSlide;
  late Animation<double> _lineWidth;
  late Animation<double> _glowOpacity;
  late Animation<double> _shoeRotate;

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _bgScale = Tween<double>(begin: 1.15, end: 1.0).animate(
      CurvedAnimation(parent: _bgController, curve: Curves.easeOutCubic),
    );

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _logoScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
      ),
    );
    _logoSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOutCubic),
    );
    _shoeRotate = Tween<double>(begin: -0.05, end: 0.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOutCubic),
    );

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOut),
    );
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOutCubic),
    );

    _lineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _lineWidth = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _lineController, curve: Curves.easeOutCubic),
    );

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _glowOpacity = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    _startSequence();
  }

  Future<void> _startSequence() async {
    _bgController.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    _logoController.forward();
    await Future.delayed(const Duration(milliseconds: 600));
    _lineController.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    _textController.forward();
    await Future.delayed(const Duration(milliseconds: 200));
    _glowController.repeat(reverse: true);
    await Future.delayed(const Duration(milliseconds: 1400));
    if (mounted) {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const LoginPage(),
          transitionsBuilder: (_, anim, __, child) => FadeTransition(
            opacity: anim,
            child: child,
          ),
          transitionDuration: const Duration(milliseconds: 600),
        ),
      );
    }
  }

  @override
  void dispose() {
    _bgController.dispose();
    _logoController.dispose();
    _textController.dispose();
    _lineController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;


    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: AnimatedBuilder(
        animation: Listenable.merge([
          _bgController,
          _logoController,
          _textController,
          _lineController,
          _glowController,
        ]),
        builder: (context, _) {
          return Stack(
            children: [
              // Background rings
              ScaleTransition(
                scale: _bgScale,
                child: Stack(
                  children: [
                    _buildRing(size.width * 1.1, 0.03),
                    _buildRing(size.width * 0.75, 0.04),
                    _buildRing(
                      size.width * 0.45,
                      0.08 * _glowOpacity.value,
                      color: const Color(0xFFE8D5A3),
                    ),
                  ],
                ),
              ),

              // Glow behind logo
              Center(
                child: Opacity(
                  opacity: _logoOpacity.value * _glowOpacity.value * 0.35,
                  child: Container(
                    width: 220,
                    height: 220,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFE8D5A3).withValues(alpha: 0.25),
                          blurRadius: 100,
                          spreadRadius: 30,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Center content
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Shoe logo
                    FadeTransition(
                      opacity: _logoOpacity,
                      child: SlideTransition(
                        position: _logoSlide,
                        child: ScaleTransition(
                          scale: _logoScale,
                          child: RotationTransition(
                            turns: _shoeRotate,
                            child: _ShoeLogoWidget(
                              glowValue: _glowOpacity.value,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 36),

                    // Gold line
                    SizeTransition(
                      sizeFactor: _lineWidth,
                      axis: Axis.horizontal,
                      child: Container(
                        width: 60,
                        height: 1.5,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Colors.transparent,
                              Color(0xFFE8D5A3),
                              Colors.transparent,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(1),
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Brand text
                    FadeTransition(
                      opacity: _textOpacity,
                      child: SlideTransition(
                        position: _textSlide,
                        child: Column(
                          children: [
                            ShaderMask(
                              shaderCallback: (bounds) =>
                                  const LinearGradient(
                                colors: [
                                  Color(0xFFFFFFFF),
                                  Color(0xFFE8D5A3),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ).createShader(bounds),
                              child: const Text(
                                'SOLE',
                                style: TextStyle(
                                  fontSize: 56,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                  letterSpacing: 18,
                                  height: 1,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'PREMIUM FOOTWEAR',
                              style: TextStyle(
                                fontSize: 10,
                                color: const Color(0xFFE8D5A3)
                                    .withValues(alpha: 0.65),
                                letterSpacing: 5,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Bottom area
              Positioned(
                bottom: 56,
                left: 0,
                right: 0,
                child: FadeTransition(
                  opacity: _textOpacity,
                  child: Column(
                    children: [
                      // Animated loading dots
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(3, (i) {
                          final delay = i * 0.33;
                          final val =
                              (_glowController.value - delay).clamp(0.0, 1.0);
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: i == 1 ? 16 : 4,
                            height: 4,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              color: const Color(0xFFE8D5A3)
                                  .withValues(alpha: 0.3 + val * 0.7),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'est. 2026',
                        style: TextStyle(
                          fontSize: 9,
                          color: Colors.white.withValues(alpha: 0.18),
                          letterSpacing: 3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Corner brackets (luxury frame)
              ..._buildCorners(_textOpacity),
            ],
          );
        },
      ),
    );
  }

  Widget _buildRing(double diameter, double opacity, {Color? color}) {
    return Center(
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: (color ?? Colors.white).withValues(alpha: opacity),
            width: 1,
          ),
        ),
      ),
    );
  }

  List<Widget> _buildCorners(Animation<double> opacity) {
    const gold = Color(0xFFE8D5A3);
    const size = 20.0;
    const pad = 28.0;

    Widget corner(AlignmentGeometry alignment, Border border) {
      return Align(
        alignment: alignment,
        child: Padding(
          padding: const EdgeInsets.all(pad),
          child: FadeTransition(
            opacity: opacity,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(border: border),
            ),
          ),
        ),
      );
    }

    final s = BorderSide(color: gold.withValues(alpha: 0.45), width: 1.5);

    return [
      corner(Alignment.topLeft,
          Border(top: s, left: s)),
      corner(Alignment.topRight,
          Border(top: s, right: s)),
      corner(Alignment.bottomLeft,
          Border(bottom: s, left: s)),
      corner(Alignment.bottomRight,
          Border(bottom: s, right: s)),
    ];
  }
}

// Custom shoe logo
class _ShoeLogoWidget extends StatelessWidget {
  final double glowValue;
  const _ShoeLogoWidget({this.glowValue = 0.5});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF141414),
        border: Border.all(
          color: const Color(0xFFE8D5A3).withValues(alpha: 0.25 + glowValue * 0.15),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE8D5A3).withValues(alpha: 0.08 * glowValue),
            blurRadius: 40,
            spreadRadius: 8,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.6),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: CustomPaint(
          size: const Size(86, 86),
          painter: _ShoePainter(),
        ),
      ),
    );
  }
}

class _ShoePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Sole
    final solePaint = Paint()
      ..color = const Color(0xFFE8D5A3)
      ..style = PaintingStyle.fill;
    final solePath = Path()
      ..moveTo(w * 0.08, h * 0.73)
      ..quadraticBezierTo(w * 0.04, h * 0.84, w * 0.18, h * 0.88)
      ..lineTo(w * 0.82, h * 0.88)
      ..quadraticBezierTo(w * 0.97, h * 0.85, w * 0.94, h * 0.75)
      ..close();
    canvas.drawPath(solePath, solePaint);

    // Upper body
    final upperPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final upperPath = Path()
      ..moveTo(w * 0.10, h * 0.73)
      ..quadraticBezierTo(w * 0.07, h * 0.53, w * 0.15, h * 0.44)
      ..quadraticBezierTo(w * 0.22, h * 0.32, w * 0.38, h * 0.27)
      ..quadraticBezierTo(w * 0.58, h * 0.22, w * 0.79, h * 0.35)
      ..quadraticBezierTo(w * 0.93, h * 0.46, w * 0.94, h * 0.62)
      ..lineTo(w * 0.94, h * 0.73)
      ..close();
    canvas.drawPath(upperPath, upperPaint);

    // Outline
    final outlinePaint = Paint()
      ..color = const Color(0xFF0A0A0A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(upperPath, outlinePaint);
    canvas.drawPath(solePath, outlinePaint);

    // Lace panel
    final lacePanelPaint = Paint()
      ..color = const Color(0xFFEAEAEA)
      ..style = PaintingStyle.fill;
    final lacePanelPath = Path()
      ..moveTo(w * 0.22, h * 0.48)
      ..quadraticBezierTo(w * 0.28, h * 0.34, w * 0.40, h * 0.29)
      ..lineTo(w * 0.64, h * 0.29)
      ..quadraticBezierTo(w * 0.74, h * 0.35, w * 0.75, h * 0.48)
      ..close();
    canvas.drawPath(lacePanelPath, lacePanelPaint);

    // Laces (gold)
    final lacePaint = Paint()
      ..color = const Color(0xFFE8D5A3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    for (int i = 0; i < 3; i++) {
      final y = h * (0.33 + i * 0.048);
      final x1 = w * (0.28 + i * 0.025);
      final x2 = w * (0.70 - i * 0.025);
      canvas.drawLine(Offset(x1, y), Offset(x2, y), lacePaint);
    }

    // Gold swoosh stripe
    final swooshPaint = Paint()
      ..color = const Color(0xFFE8D5A3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;
    final swooshPath = Path()
      ..moveTo(w * 0.18, h * 0.63)
      ..quadraticBezierTo(w * 0.48, h * 0.51, w * 0.82, h * 0.57);
    canvas.drawPath(swooshPath, swooshPaint);

    // Heel tab
    final heelPaint = Paint()
      ..color = const Color(0xFFE8D5A3)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.08, h * 0.44, w * 0.10, h * 0.18),
        const Radius.circular(3),
      ),
      heelPaint,
    );

    // Small dot eyelets on lace panel
    final eyeletPaint = Paint()
      ..color = const Color(0xFFE8D5A3)
      ..style = PaintingStyle.fill;
    for (int i = 0; i < 3; i++) {
      final y = h * (0.33 + i * 0.048);
      canvas.drawCircle(Offset(w * 0.27, y), 2, eyeletPaint);
      canvas.drawCircle(Offset(w * 0.71, y), 2, eyeletPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}