import 'package:flutter/material.dart';
import 'package:untitled1/main.dart';

import '../../api/functionsapi/funaction.dart';
import '../../api/link/links.dart';
import '../../app/routes.dart';

/// شاشة تسجيل الدخول
/// الوظيفة: تسمح للمستخدمين بتسجيل الدخول إلى النظام
/// ترتبط مع:
/// - register_screen.dart (للانتقال إلى إنشاء حساب جديد)
/// - forgot_password_screen.dart (للانتقال إلى استعادة كلمة المرور)
/// - routes.dart (للتنقل إلى Dashboard بعد تسجيل الدخول الناجح)
/// - funaction.dart (لإرسال بيانات تسجيل الدخول إلى الخادم)
/// تأخذ بيانات من: حقول الإدخال (البريد الإلكتروني وكلمة المرور)
/// ترسل بيانات إلى: الخادم عبر funaction.dart للتحقق من صحة بيانات الدخول
class LoginScreen extends StatelessWidget {
  LoginScreen({Key? key}) : super(key: key);

  // 👇 متحكمات النص للتحكم بالحقول
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // 🔑 مفتاح النموذج للتحقق من صحة البيانات
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // 🔌 كائن للتعامل مع طلبات API
  final ApiService _api = ApiService();

  // 🛑 دالة عرض رسائل الخطأ
  void _showErrorSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // ➡️ الانتقال إلى شاشة إنشاء حساب جديد
  void _goToRegister(BuildContext context) {
    Navigator.pushNamed(context, Routes.register);
  }

  // ➡️ الانتقال إلى شاشة استعادة كلمة المرور
  void _goToForgotPassword(BuildContext context) {
    Navigator.pushNamed(context, Routes.forgotPassword);
  }

  @override
  Widget build(BuildContext context) {
    bool _obscurePassword = true; // متغير محلي لإظهار/إخفاء كلمة المرور

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 60),

                // شعار التطبيق
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.business,
                    size: 60,
                    color: Colors.blue,
                  ),
                ),

                const SizedBox(height: 32),

                // عنوان الشاشة
                Text(
                  'تسجيل الدخول',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: Colors.blue.shade900,
                  ),
                ),

                const SizedBox(height: 8),

                // وصف الشاشة
                Text(
                  'أدخل بيانات الدخول للوصول إلى حسابك',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),

                const SizedBox(height: 40),

                // حقل البريد الإلكتروني
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'البريد الإلكتروني',
                    prefixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى إدخال البريد الإلكتروني';
                    }
                    if (!value.contains('@')) {
                      return 'يرجى إدخال بريد إلكتروني صالح';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // حقل كلمة المرور
                StatefulBuilder(
                  builder: (context, setState) => TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      labelText: 'كلمة المرور',
                      prefixIcon: const Icon(Icons.lock_outline),
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'يرجى إدخال كلمة المرور';
                      }
                      if (value.length < 6) {
                        return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                      }
                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 16),

                // رابط استعادة كلمة المرور
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () => _goToForgotPassword(context),
                    child: const Text('نسيت كلمة المرور؟'),
                  ),
                ),

                const SizedBox(height: 30),

                // زر تسجيل الدخول
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () async {
                      ApiService _api = ApiService();

                      // إرسال البيانات
                      var response = await _api
                          .postRequest(ApiLinks.linklogin, {
                            'email': _emailController.text,
                            'password': _passwordController.text,
                          });

                      // التحقق من النتيجة وعرض رسالة مناسبة
                      if (response['status'] == 'success') {
                        var userData =
                            response['data'][0]; // أخذ أول عنصر من القائمة

                        sharedPref.setString(
                          'id',
                          userData['user_id'].toString(),
                        );
                        sharedPref.setString('username', userData['username']);
                        sharedPref.setString('email', userData['email']);
                        sharedPref.setString('phone', userData['phone']);
                        sharedPref.setString(
                          'role',
                          userData['role'].toString(),
                        );
                        sharedPref.setString(
                          'created_at',
                          userData['created_at'],
                        );

                        showMessage(context, "تم تسجيل الدخول بنجاح!", true);

                        // الانتقال للDashboard بعد ثانيتين
                        Future.delayed(const Duration(seconds: 2), () {
                          AppRouter.toDashboard(context);
                        });
                      } else {
                        // عرض رسالة خطأ
                        showMessage(context, response['message'], false);
                      }
                    },
                    child: const Text(
                      'تسجيل الدخول',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // رابط إنشاء حساب جديد
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('ليس لديك حساب؟'),
                    TextButton(
                      onPressed: () => _goToRegister(context),
                      child: const Text('إنشاء حساب جديد'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void showMessage(BuildContext context, String message, bool isSuccess) {
  final snackBar = SnackBar(
    content: Row(
      children: [
        Icon(isSuccess ? Icons.check_circle : Icons.error, color: Colors.white),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            message,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    ),
    backgroundColor: isSuccess ? Colors.green : Colors.red,
    behavior: SnackBarBehavior.floating,
    margin: const EdgeInsets.all(16),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    duration: const Duration(seconds: 3),
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}
