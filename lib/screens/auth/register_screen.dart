import 'package:flutter/material.dart';

import '../../api/functionsapi/funaction.dart';
import '../../api/link/links.dart';
import '../../api/models/agency_model.dart';
import '../../app/routes.dart';

/// شاشة إنشاء حساب جديد
/// الوظيفة: السماح بإنشاء حساب مؤسسة عقارية ومسؤول
/// تحتوي على حقول المؤسسة، المسؤول، إعدادات النظام، والشروط والأحكام
/// ملاحظة: الآن StatelessWidget مع إدارة الحالة عبر متغيرات داخلية
class RegisterScreen extends StatelessWidget {
  RegisterScreen({Key? key}) : super(key: key);

  // ============================
  // متحكمات النص لكل الحقول
  // ============================
  final TextEditingController _agencyNameController = TextEditingController();
  final TextEditingController _commercialRegistrationController =
      TextEditingController();
  final TextEditingController _taxNumberController = TextEditingController();
  final TextEditingController _agencyEmailController = TextEditingController();
  final TextEditingController _agencyPhoneController = TextEditingController();
  final TextEditingController _agencyAddressController =
      TextEditingController();
  final TextEditingController _adminNameController = TextEditingController();
  final TextEditingController _adminEmailController = TextEditingController();
  final TextEditingController _adminPhoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // مفتاح النموذج للتحقق من الصحة
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // ============================
  // متغيرات Stateful داخلية
  // ============================
  final ValueNotifier<String?> _selectedAgencyType = ValueNotifier(null);
  final ValueNotifier<String?> _selectedCurrency = ValueNotifier('SAR');
  final ValueNotifier<String?> _selectedLanguage = ValueNotifier('ar');
  final ValueNotifier<String?> _selectedTimezone = ValueNotifier('Asia/Riyadh');
  final ValueNotifier<bool> _acceptTerms = ValueNotifier(false);
  final ValueNotifier<bool> _acceptNewsletter = ValueNotifier(false);
  final ValueNotifier<bool> _isLoading = ValueNotifier(false);

  // دالة لعرض رسائل الخطأ
  void _showErrorSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  // دالة الانتقال إلى شاشة تسجيل الدخول
  void _goToLogin(BuildContext context) {
    Navigator.pushReplacementNamed(context, Routes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إنشاء حساب جديد'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      // ========================================
      // الجسم الرئيسي مع مراقبة حالة التحميل
      // ========================================
      body: ValueListenableBuilder<bool>(
        valueListenable: _isLoading,
        builder: (context, loading, child) {
          if (loading) {
            return const Center(child: CircularProgressIndicator());
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAgencySection(),
                  const SizedBox(height: 24),
                  _buildAdminSection(),
                  const SizedBox(height: 24),
                  _buildSettingsSection(),
                  const SizedBox(height: 24),
                  _buildTermsSection(),
                  const SizedBox(height: 32),
                  // زر إنشاء الحساب
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () async {
                        _isLoading.value = true;
                        ApiService _api = ApiService();
                        // جمع البيانات من الحقول
                        final data = {
                          "agency_name": _agencyNameController.text,
                          "email": _agencyEmailController.text,
                          "phone": _agencyPhoneController.text,
                          "address": _agencyAddressController.text,
                          "commercial_registration":
                              _commercialRegistrationController.text,
                          "tax_number": _taxNumberController.text,
                          "username": _adminNameController.text,
                          "useremail": _adminEmailController.text,
                          "userphone": _adminPhoneController.text,
                          "password": _passwordController.text,
                        };

                        // استدعاء ApiService مع الرابط من ApiLinks
                        final response = await _api.postRequest(
                          ApiLinks.register,
                          data,
                        );

                        _isLoading.value = false;

                        if (response["status"] == "success") {
                          // تحويل الرد إلى موديل Agency
                          final agency = Agency.fromJson(response["data"]);
                          print("تم إنشاء المؤسسة: ${agency.agencyName}");
                          _goToLogin(context);
                        } else {
                          _showErrorSnackbar(context, response["message"]);
                        }
                      },
                      child: const Text("إنشاء الحساب"),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // زر الانتقال لتسجيل الدخول
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: () => _goToLogin(context),
                      child: const Text('لديك حساب؟ سجل الدخول'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ============================
  // قسم بيانات المؤسسة
  // ============================
  Widget _buildAgencySection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'بيانات المؤسسة',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _agencyNameController,
              decoration: const InputDecoration(
                labelText: 'اسم المؤسسة *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.business),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _commercialRegistrationController,
              decoration: const InputDecoration(
                labelText: 'رقم السجل التجاري *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.numbers),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _taxNumberController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'الرقم الضريبي (15 رقم) *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.receipt),
              ),
            ),
            const SizedBox(height: 16),
            // Dropdown نوع المؤسسة
            ValueListenableBuilder<String?>(
              valueListenable: _selectedAgencyType,
              builder: (context, value, child) {
                return DropdownButtonFormField<String>(
                  value: value,
                  decoration: const InputDecoration(
                    labelText: 'نوع المؤسسة *',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.category),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'company', child: Text('شركة')),
                    DropdownMenuItem(
                      value: 'establishment',
                      child: Text('مؤسسة'),
                    ),
                    DropdownMenuItem(
                      value: 'office',
                      child: Text('مكتب عقاري'),
                    ),
                    DropdownMenuItem(value: 'individual', child: Text('فردي')),
                  ],
                  onChanged: (val) => _selectedAgencyType.value = val,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // ============================
  // قسم بيانات المسؤول
  // ============================
  Widget _buildAdminSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'بيانات المسؤول',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _adminNameController,
              decoration: const InputDecoration(
                labelText: 'اسم المسؤول الكامل *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _adminEmailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'البريد الإلكتروني للمسؤول *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _adminPhoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'هاتف المسؤول *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================
  // قسم إعدادات النظام
  // ============================
  Widget _buildSettingsSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'إعدادات النظام',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ValueListenableBuilder<String?>(
              valueListenable: _selectedCurrency,
              builder: (context, value, child) {
                return DropdownButtonFormField<String>(
                  value: value,
                  decoration: const InputDecoration(
                    labelText: 'العملة الافتراضية',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.currency_exchange),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'SAR',
                      child: Text('ريال سعودي (SAR)'),
                    ),
                    DropdownMenuItem(
                      value: 'USD',
                      child: Text('دولار أمريكي (USD)'),
                    ),
                    DropdownMenuItem(value: 'EUR', child: Text('يورو (EUR)')),
                  ],
                  onChanged: (val) => _selectedCurrency.value = val,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // ============================
  // قسم الشروط والأحكام
  // ============================
  Widget _buildTermsSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'الشروط والأحكام',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ValueListenableBuilder<bool>(
              valueListenable: _acceptTerms,
              builder: (context, value, child) {
                return CheckboxListTile(
                  title: const Text('أوافق على شروط الاستخدام وسياسة الخصوصية'),
                  value: value,
                  onChanged: (val) => _acceptTerms.value = val ?? false,
                );
              },
            ),
            ValueListenableBuilder<bool>(
              valueListenable: _acceptNewsletter,
              builder: (context, value, child) {
                return CheckboxListTile(
                  title: const Text(
                    'أوافق على تلقي العروض والتحديثات عبر البريد الإلكتروني',
                  ),
                  value: value,
                  onChanged: (val) => _acceptNewsletter.value = val ?? false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
