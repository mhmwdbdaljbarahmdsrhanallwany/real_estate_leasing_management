import 'dart:math';

import 'package:flutter/material.dart';
import 'package:untitled1/app/routes.dart';

import '../../main.dart';

// شاشة الـ Splash Screen
// الوظيفة: أول شاشة تظهر عند فتح التطبيق، تعرض شعار التطبيق
// وتقوم ببعض العمليات الأولية قبل الانتقال لشاشة تسجيل الدخول
// ترتبط مع: routes.dart (للانتقال إلى Login Screen)

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  // متغيرات للـ Animation
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _logoAnimation;

  @override
  void initState() {
    super.initState();

    // تهيئة الـ Animation Controller
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    // تعريف الـ Animations
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Interval(0.3, 0.8, curve: Curves.elasticOut),
      ),
    );

    _logoAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Interval(0.5, 1.0, curve: Curves.easeInOut),
      ),
    );

    // بدء الـ Animation
    _animationController.forward();

    // الانتقال لشاشة تسجيل الدخول بعد 3 ثواني
    _navigateToLogin();
  }

  void _navigateToLogin() async {
    await Future.delayed(const Duration(seconds: 4));

    if (!mounted) return;

    final userId = sharedPref.getString('id');

    if (userId == null) {
      //  غير مسجل دخول
      Navigator.pushReplacementNamed(context, Routes.login);
    } else {
      // مسجل دخول
      Navigator.pushReplacementNamed(context, Routes.dashboard);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          // تدرج ألوان أنيق
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2196F3), // أزرق فاتح
              Color(0xFF1976D2), // أزرق متوسط
              Color(0xFF0D47A1), // أزرق داكن
            ],
            stops: [0.1, 0.5, 0.9],
          ),
        ),
        child: Stack(
          children: [
            // خلفية مموجة
            _buildWaveBackground(),

            // المحتوى الرئيسي
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // الشعار مع Animation
                  _buildAnimatedLogo(),

                  SizedBox(height: 30),

                  // الاسم مع Animation
                  _buildAnimatedTitle(),

                  SizedBox(height: 20),

                  // الوصف مع Animation
                  _buildAnimatedDescription(),

                  SizedBox(height: 50),

                  // مؤشر التحميل
                  _buildLoadingIndicator(),
                ],
              ),
            ),

            // معلومات النسخة
            _buildVersionInfo(),

            // شعار الشركة في الأسفل
            _buildCompanyLogo(),
          ],
        ),
      ),
    );
  }

  // خلفية مموجة متحركة
  Widget _buildWaveBackground() {
    return Positioned.fill(
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return CustomPaint(
            painter: WavePainter(animationValue: _animationController.value),
          );
        },
      ),
    );
  }

  // الشعار المتحرك
  Widget _buildAnimatedLogo() {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 20,
                  spreadRadius: 5,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // دائرة متحركة
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue.shade400, Colors.blue.shade600],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                    ),
                  ),

                  // الأيقونة الرئيسية
                  Transform.rotate(
                    angle: _logoAnimation.value * 2 * 3.14,
                    child: Icon(Icons.apartment, size: 60, color: Colors.white),
                  ),

                  // تأثير لامع
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.3),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // العنوان المتحرك
  Widget _buildAnimatedTitle() {
    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - _fadeAnimation.value)),
            child: Text(
              'عقاركم',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: 'Cairo',
                shadows: [
                  Shadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // الوصف المتحرك
  Widget _buildAnimatedDescription() {
    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - _fadeAnimation.value)),
            child: Text(
              'نظام إدارة العقارات الذكي',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white.withOpacity(0.9),
                fontFamily: 'Cairo',
                letterSpacing: 1.5,
              ),
            ),
          ),
        );
      },
    );
  }

  // مؤشر التحميل
  Widget _buildLoadingIndicator() {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Container(
          width: 200,
          height: 4,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Stack(
            children: [
              // خط التقدم المتحرك
              Positioned(
                left: 0,
                child: Container(
                  width: 200 * _animationController.value,
                  height: 4,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.8),
                        Colors.white,
                        Colors.white.withOpacity(0.8),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.5),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // معلومات النسخة
  Widget _buildVersionInfo() {
    return Positioned(
      bottom: 100,
      right: 0,
      left: 0,
      child: Center(
        child: AnimatedBuilder(
          animation: _fadeAnimation,
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimation.value,
              child: Text(
                'الإصدار 1.0.0',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 14,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // شعار الشركة في الأسفل
  Widget _buildCompanyLogo() {
    return Positioned(
      bottom: 40,
      right: 0,
      left: 0,
      child: Center(
        child: AnimatedBuilder(
          animation: _fadeAnimation,
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimation.value,
              child: Column(
                children: [
                  Text(
                    'Powered by',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'TechSolutions',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// فنان الرسم المموج (Wave Painter)
class WavePainter extends CustomPainter {
  final double animationValue;

  WavePainter({required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    final path = Path();

    // رسم موجات متحركة
    for (int i = 0; i < 3; i++) {
      path.reset();

      // بداية الموجة
      path.moveTo(0, size.height * (0.7 + i * 0.05));

      // رسم الموجة
      for (double x = 0; x <= size.width; x += 10) {
        final y =
            size.height * (0.7 + i * 0.05) +
            sin((x / size.width * 4 * 3.14) + (animationValue * 2 * 3.14) + i) *
                (20 - i * 5);

        if (x == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }

      // إغلاق المسار
      path.lineTo(size.width, size.height);
      path.lineTo(0, size.height);
      path.close();

      // رسم الموجة
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant WavePainter oldDelegate) {
    return animationValue != oldDelegate.animationValue;
  }
}
