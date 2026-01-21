import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/routes.dart';

// اعلان عن متغير من نوع ال شيرد بريفرنس
late SharedPreferences sharedPref;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  sharedPref = await SharedPreferences.getInstance();
  runApp(const RealEstateApp());
}

class RealEstateApp extends StatelessWidget {
  const RealEstateApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //  يربط مع: app.dart (مصمم الواجهة الرئيسي)
      debugShowCheckedModeBanner: false,
      title: 'إدارة تأجير العقارات',
      theme: _buildAppTheme(),
      initialRoute: Routes.splash, // دائماً سبلاش
      onGenerateRoute: AppRouter.generateRoute,
      navigatorKey: AppRouter.navigatorKey,
    );
  }
  //  Routes.splash,

  // تصميم ثيم التطبيق
  ThemeData _buildAppTheme() {
    return ThemeData(
      primaryColor: const Color(0xFF2196F3), // أزرق أساسي
      primarySwatch: Colors.blue,
      secondaryHeaderColor: const Color(0xFF4CAF50), // أخضر
      scaffoldBackgroundColor: Colors.grey[50],
      fontFamily: 'Cairo', // خط عربي

      appBarTheme: AppBarTheme(
        color: Colors.white,
        elevation: 1,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.blue[900],
          fontSize: 18,
          fontWeight: FontWeight.bold,
          fontFamily: 'Cairo',
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),

      textTheme: TextTheme(
        displayLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.blue[900],
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
        bodyLarge: TextStyle(fontSize: 16, color: Colors.grey[800]),
        bodyMedium: TextStyle(fontSize: 14, color: Colors.grey[600]),
      ),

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
          borderSide: const BorderSide(color: Color(0xFF2196F3), width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),

      buttonTheme: ButtonThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
      ),
    );
  }
}
