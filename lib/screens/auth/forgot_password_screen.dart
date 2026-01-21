import 'package:flutter/material.dart';

import '../../api/functionsapi/funaction.dart';
import '../../app/routes.dart';

// شاشة استعادة كلمة المرور
// الوظيفة: تسمح للمستخدمين باستعادة كلمة المرور عن طريق البريد الإلكتروني
// ترتبط مع:
// - login_screen.dart (للرجوع إلى تسجيل الدخول)
// - funaction.dart (لإرسال طلب استعادة كلمة المرور إلى الخادم)
// تأخذ بيانات من: حقل البريد الإلكتروني
// ترسل بيانات إلى: الخادم عبر funaction.dart لإرسال رابط إعادة تعيين كلمة المرور

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  // متحكم نص البريد الإلكتروني
  final TextEditingController _emailController = TextEditingController();

  // مفتاح النموذج للتحقق من البيانات
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // متغير حالة التحميل
  bool _isLoading = false;

  // متغير لإظهار رسالة النجاح
  bool _showSuccessMessage = false;

  // كائن للتعامل مع طلبات API
  final ApiService _api = ApiService();

  // دالة إرسال طلب استعادة كلمة المرور
  Future<void> _sendResetRequest() async {
    // التحقق من صحة البيانات المدخلة
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // تفعيل حالة التحميل
    setState(() {
      _isLoading = true;
    });

    try {
      // إرسال طلب استعادة كلمة المرور إلى الخادم
      final response = await _api.postRequest(
        'https://api.example.com/forgot-password',
        {'email': _emailController.text.trim()},
      );

      // التحقق من استجابة الخادم
      if (response['status'] == 'success') {
        // إذا نجح الطلب، إظهار رسالة النجاح
        setState(() {
          _showSuccessMessage = true;
        });
      } else {
        // إذا فشل الطلب، عرض رسالة خطأ
        _showErrorSnackbar(response['message'] ?? 'فشل إرسال طلب الاستعادة');
      }
    } catch (e) {
      // معالجة الأخطاء
      _showErrorSnackbar('حدث خطأ في الاتصال');
    } finally {
      // إيقاف حالة التحميل
      setState(() {
        _isLoading = false;
      });
    }
  }

  // دالة لعرض رسائل الخطأ
  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // دالة الرجوع إلى شاشة تسجيل الدخول
  void _goToLogin() {
    Navigator.pushReplacementNamed(context, Routes.login);
  }

  // دالة إعادة تعيين النموذج
  void _resetForm() {
    setState(() {
      _showSuccessMessage = false;
      _emailController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('استعادة كلمة المرور'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // مسافة من الأعلى
                    const SizedBox(height: 40),

                    // أيقونة الشاشة
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.lock_reset,
                        size: 50,
                        color: Colors.blue,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // عنوان الشاشة
                    Text(
                      'استعادة كلمة المرور',
                      style: Theme.of(context).textTheme.headlineLarge
                          ?.copyWith(color: Colors.blue.shade900),
                    ),

                    const SizedBox(height: 8),

                    // وصف الشاشة
                    Text(
                      'أدخل بريدك الإلكتروني لإرسال رابط إعادة تعيين كلمة المرور',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 40),

                    // إذا ظهرت رسالة النجاح
                    if (_showSuccessMessage)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.green.shade200),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.check_circle,
                              color: Colors.green,
                              size: 48,
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'تم إرسال رابط إعادة التعيين',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'تم إرسال رابط إعادة تعيين كلمة المرور إلى البريد الإلكتروني:',
                              style: TextStyle(color: Colors.grey.shade700),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _emailController.text,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                ElevatedButton(
                                  onPressed: _resetForm,
                                  child: const Text('إرسال طلب آخر'),
                                ),
                                OutlinedButton(
                                  onPressed: _goToLogin,
                                  child: const Text('العودة لتسجيل الدخول'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      )
                    else
                      // نموذج إدخال البريد الإلكتروني
                      Column(
                        children: [
                          // حقل البريد الإلكتروني
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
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

                          const SizedBox(height: 32),

                          // زر إرسال طلب الاستعادة
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: _sendResetRequest,
                              child: const Text(
                                'إرسال رابط الاستعادة',
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // زر العودة لتسجيل الدخول
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: OutlinedButton(
                              onPressed: _goToLogin,
                              child: const Text('العودة لتسجيل الدخول'),
                            ),
                          ),
                        ],
                      ),

                    const SizedBox(height: 40),

                    // نص إرشادي
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        'ملاحظة: ستتلقى رابط إعادة تعيين كلمة المرور على بريدك الإلكتروني خلال دقائق.',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  @override
  void dispose() {
    // تنظيف المتحكم عند إغلاق الشاشة
    _emailController.dispose();
    super.dispose();
  }
}
