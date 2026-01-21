import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:untitled1/app/routes.dart';

import '../screens/auth/login_screen.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:real_estate_leasing_management_project/screens/auth/login_screen.dart';
// import 'package:real_estate_leasing_management_project/screens/dashboard/dashboard_screen.dart';
// import 'package:real_estate_leasing_management_project/screens/splash/splash_screen.dart';
// import 'package:real_estate_leasing_management_project/utils/constants.dart';

class RealEstateApp extends StatelessWidget {
  const RealEstateApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // يربط مع: main.dart (بداية التطبيق) و routes.dart (التنقل بين الصفحات)
      debugShowCheckedModeBanner: false,
      theme: _buildLightTheme(),
      darkTheme: _buildDarkTheme(),
      themeMode: ThemeMode.light,

      // دعم اللغات والتوجيه
      locale: const Locale('ar'), // اللغة العربية افتراضياً
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ar'), // العربية
        Locale('en'), // الإنجليزية
      ],

      //  نظام التنقل والروابط
      initialRoute: Routes.splash,
      routes: {
        // Routes.splash: (context) => const SplashScreen(),
        Routes.login: (context) => LoginScreen(),
        // Routes.dashboard: (context) => const DashboardScreen(),
      },

      // التعامل مع الروابط غير المعرفة
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('صفحة غير موجودة')),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    '404',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'الصفحة غير موجودة',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, Routes.dashboard),
                    child: const Text('العودة للرئيسية'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ثيم الفاتح (النهاري)
  ThemeData _buildLightTheme() {
    return ThemeData(
      primaryColor: AppColors.primary,
      primarySwatch: Colors.blue,
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        titleTextStyle: TextStyle(
          color: Colors.blue[900],
          fontSize: 18,
          fontWeight: FontWeight.bold,
          fontFamily: 'Cairo',
        ),
      ),

      // تصميم النصوص
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
          fontFamily: 'Cairo',
        ),
        headlineMedium: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
          fontFamily: 'Cairo',
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: Colors.black87,
          fontFamily: 'Cairo',
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: Colors.grey,
          fontFamily: 'Cairo',
        ),
      ),

      // تصميم الأزرار
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Cairo',
          ),
        ),
      ),

      // تصميم حقول الإدخال
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        labelStyle: TextStyle(color: Colors.grey[600]),
        hintStyle: TextStyle(color: Colors.grey[500]),
      ),
    );
  }

  // ثيم الدارك (الليلي)
  ThemeData _buildDarkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: Colors.grey[900],
      appBarTheme: AppBarTheme(backgroundColor: Colors.grey[900], elevation: 0),
      // ... باقي إعدادات الدارك ثيم
    );
  }
}

// ألوان التطبيق
class AppColors {
  static const Color primary = Color(0xFF2196F3); // أزرق
  static const Color secondary = Color(0xFF4CAF50); // أخضر
  static const Color accent = Color(0xFFFF9800); // برتقالي
  static const Color background = Color(0xFFF5F5F5); // خلفية فاتحة
  static const Color success = Color(0xFF4CAF50); // أخضر نجاح
  static const Color warning = Color(0xFFFF9800); // برتقالي تحذير
  static const Color error = Color(0xFFF44336); // أحمر خطأ
  static const Color textPrimary = Color(0xFF333333); // نص رئيسي
  static const Color textSecondary = Color(0xFF666666); // نص ثانوي
}
