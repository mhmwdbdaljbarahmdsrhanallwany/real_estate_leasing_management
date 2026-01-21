import 'package:flutter/material.dart';

// شاشة إعدادات المؤسسة
// الوظيفة: إدارة إعدادات المؤسسة والنظام
// تحتوي على: إعدادات الحساب، إعدادات النظام، إعدادات الفواتير

class AgencySettings extends StatefulWidget {
  const AgencySettings({Key? key}) : super(key: key);

  @override
  State<AgencySettings> createState() => _AgencySettingsState();
}

class _AgencySettingsState extends State<AgencySettings> {
  // إعدادات النظام
  bool _enableNotifications = true;
  bool _enableEmailAlerts = true;
  bool _enableSMSAlerts = true;
  bool _autoRenewSubscription = true;
  bool _showArabicOnly = false;

  // إعدادات الفواتير
  String _defaultCurrency = 'SAR';
  String _invoicePrefix = 'INV';
  int _invoiceStartNumber = 1001;
  int _dueDays = 15;
  double _lateFeePercentage = 5.0;
  bool _sendInvoiceAuto = true;

  // إعدادات الأمان
  bool _requireTwoFactor = false;
  bool _requireStrongPassword = true;
  bool _sessionTimeout = true;
  int _sessionTimeoutMinutes = 30;
  bool _ipRestriction = false;

  // إعدادات الإشعارات
  bool _notifyNewContract = true;
  bool _notifyPaymentReceived = true;
  bool _notifyPaymentOverdue = true;
  bool _notifyContractExpiring = true;
  bool _notifyMaintenanceRequest = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إعدادات المؤسسة'),
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: _saveSettings,
            tooltip: 'حفظ الإعدادات',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // إعدادات النظام
            _buildSectionCard(
              title: 'إعدادات النظام',
              icon: Icons.settings,
              children: [
                SwitchListTile(
                  title: Text('تفعيل الإشعارات'),
                  subtitle: Text('تلقي الإشعارات داخل التطبيق'),
                  value: _enableNotifications,
                  onChanged: (value) =>
                      setState(() => _enableNotifications = value),
                ),
                SwitchListTile(
                  title: Text('تنبيهات البريد الإلكتروني'),
                  subtitle: Text('إرسال تنبيهات إلى البريد الإلكتروني'),
                  value: _enableEmailAlerts,
                  onChanged: (value) =>
                      setState(() => _enableEmailAlerts = value),
                ),
                SwitchListTile(
                  title: Text('تنبيهات الرسائل النصية'),
                  subtitle: Text('إرسال تنبيهات عبر الرسائل النصية'),
                  value: _enableSMSAlerts,
                  onChanged: (value) =>
                      setState(() => _enableSMSAlerts = value),
                ),
                SwitchListTile(
                  title: Text('التجديد التلقائي للاشتراك'),
                  subtitle: Text('تجديد الاشتراك تلقائياً عند انتهائه'),
                  value: _autoRenewSubscription,
                  onChanged: (value) =>
                      setState(() => _autoRenewSubscription = value),
                ),
                SwitchListTile(
                  title: Text('عرض العربية فقط'),
                  subtitle: Text('إظهار النصوص باللغة العربية فقط'),
                  value: _showArabicOnly,
                  onChanged: (value) => setState(() => _showArabicOnly = value),
                ),
              ],
            ),

            SizedBox(height: 20),

            // إعدادات الفواتير
            _buildSectionCard(
              title: 'إعدادات الفواتير',
              icon: Icons.receipt_long,
              children: [
                ListTile(
                  title: Text('العملة الافتراضية'),
                  trailing: DropdownButton<String>(
                    value: _defaultCurrency,
                    onChanged: (value) =>
                        setState(() => _defaultCurrency = value!),
                    items: [
                      DropdownMenuItem(
                        value: 'SAR',
                        child: Text('ريال سعودي (SAR)'),
                      ),
                      DropdownMenuItem(
                        value: 'USD',
                        child: Text('دولار أمريكي (USD)'),
                      ),
                      DropdownMenuItem(value: 'EUR', child: Text('يورو (EUR)')),
                      DropdownMenuItem(
                        value: 'AED',
                        child: Text('درهم إماراتي (AED)'),
                      ),
                    ],
                  ),
                ),
                Divider(),
                ListTile(
                  title: Text('بادئة الفواتير'),
                  trailing: SizedBox(
                    width: 100,
                    child: TextField(
                      controller: TextEditingController(text: _invoicePrefix),
                      onChanged: (value) => _invoicePrefix = value,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Divider(),
                ListTile(
                  title: Text('رقم بداية الفواتير'),
                  trailing: SizedBox(
                    width: 100,
                    child: TextField(
                      controller: TextEditingController(
                        text: _invoiceStartNumber.toString(),
                      ),
                      onChanged: (value) =>
                          _invoiceStartNumber = int.tryParse(value) ?? 1001,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Divider(),
                ListTile(
                  title: Text('أيام الاستحقاق'),
                  trailing: SizedBox(
                    width: 100,
                    child: TextField(
                      controller: TextEditingController(
                        text: _dueDays.toString(),
                      ),
                      onChanged: (value) =>
                          _dueDays = int.tryParse(value) ?? 15,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(suffixText: 'أيام'),
                    ),
                  ),
                ),
                Divider(),
                ListTile(
                  title: Text('نسبة الرسوم المتأخرة'),
                  trailing: SizedBox(
                    width: 100,
                    child: TextField(
                      controller: TextEditingController(
                        text: _lateFeePercentage.toString(),
                      ),
                      onChanged: (value) =>
                          _lateFeePercentage = double.tryParse(value) ?? 5.0,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(suffixText: '%'),
                    ),
                  ),
                ),
                Divider(),
                SwitchListTile(
                  title: Text('إرسال الفاتورة تلقائياً'),
                  subtitle: Text('إرسال الفاتورة تلقائياً عند إنشائها'),
                  value: _sendInvoiceAuto,
                  onChanged: (value) =>
                      setState(() => _sendInvoiceAuto = value),
                ),
              ],
            ),

            SizedBox(height: 20),

            // إعدادات الأمان
            _buildSectionCard(
              title: 'إعدادات الأمان',
              icon: Icons.security,
              children: [
                SwitchListTile(
                  title: Text('المصادقة الثنائية'),
                  subtitle: Text('طلب رمز إضافي عند تسجيل الدخول'),
                  value: _requireTwoFactor,
                  onChanged: (value) =>
                      setState(() => _requireTwoFactor = value),
                ),
                SwitchListTile(
                  title: Text('كلمات مرور قوية'),
                  subtitle: Text(
                    'إجبار المستخدمين على استخدام كلمات مرور قوية',
                  ),
                  value: _requireStrongPassword,
                  onChanged: (value) =>
                      setState(() => _requireStrongPassword = value),
                ),
                SwitchListTile(
                  title: Text('انتهاء الجلسة تلقائياً'),
                  subtitle: Text(
                    'تسجيل الخروج تلقائياً بعد فترة من عدم النشاط',
                  ),
                  value: _sessionTimeout,
                  onChanged: (value) => setState(() => _sessionTimeout = value),
                ),
                if (_sessionTimeout)
                  ListTile(
                    title: Text('مدة انتهاء الجلسة'),
                    trailing: SizedBox(
                      width: 100,
                      child: TextField(
                        controller: TextEditingController(
                          text: _sessionTimeoutMinutes.toString(),
                        ),
                        onChanged: (value) =>
                            _sessionTimeoutMinutes = int.tryParse(value) ?? 30,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(suffixText: 'دقيقة'),
                      ),
                    ),
                  ),
                SwitchListTile(
                  title: Text('تقييد عناوين IP'),
                  subtitle: Text('السماح بالدخول من عناوين IP محددة فقط'),
                  value: _ipRestriction,
                  onChanged: (value) => setState(() => _ipRestriction = value),
                ),
                if (_ipRestriction)
                  ListTile(
                    title: Text('عناوين IP المسموحة'),
                    subtitle: Text('192.168.1.1, 10.0.0.1'),
                    trailing: IconButton(
                      icon: Icon(Icons.edit),
                      onPressed: _editIPAddresses,
                    ),
                  ),
              ],
            ),

            SizedBox(height: 20),

            // إعدادات الإشعارات
            _buildSectionCard(
              title: 'إعدادات الإشعارات',
              icon: Icons.notifications,
              children: [
                SwitchListTile(
                  title: Text('عقود جديدة'),
                  subtitle: Text('إشعار عند إنشاء عقد جديد'),
                  value: _notifyNewContract,
                  onChanged: (value) =>
                      setState(() => _notifyNewContract = value),
                ),
                SwitchListTile(
                  title: Text('استلام دفعات'),
                  subtitle: Text('إشعار عند استلام دفعة جديدة'),
                  value: _notifyPaymentReceived,
                  onChanged: (value) =>
                      setState(() => _notifyPaymentReceived = value),
                ),
                SwitchListTile(
                  title: Text('دفعات متأخرة'),
                  subtitle: Text('إشعار عند تأخر دفعة'),
                  value: _notifyPaymentOverdue,
                  onChanged: (value) =>
                      setState(() => _notifyPaymentOverdue = value),
                ),
                SwitchListTile(
                  title: Text('عقود منتهية'),
                  subtitle: Text('إشعار قبل انتهاء العقد'),
                  value: _notifyContractExpiring,
                  onChanged: (value) =>
                      setState(() => _notifyContractExpiring = value),
                ),
                SwitchListTile(
                  title: Text('طلبات صيانة'),
                  subtitle: Text('إشعار عند استلام طلب صيانة'),
                  value: _notifyMaintenanceRequest,
                  onChanged: (value) =>
                      setState(() => _notifyMaintenanceRequest = value),
                ),
              ],
            ),

            SizedBox(height: 20),

            // إجراءات متقدمة
            _buildSectionCard(
              title: 'إجراءات متقدمة',
              icon: Icons.build,
              children: [
                ListTile(
                  leading: Icon(Icons.backup, color: Colors.blue),
                  title: Text('نسخ احتياطي للبيانات'),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _backupData,
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.restore, color: Colors.orange),
                  title: Text('استعادة بيانات'),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _restoreData,
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.delete, color: Colors.red),
                  title: Text('مسح بيانات الاختبار'),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _clearTestData,
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.info, color: Colors.green),
                  title: Text('سجل التغييرات'),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _viewChangeLog,
                ),
              ],
            ),

            SizedBox(height: 30),

            // أزرار الحفظ والإعادة
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _saveSettings,
                    icon: Icon(Icons.save),
                    label: Text('حفظ الإعدادات'),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _resetSettings,
                    icon: Icon(Icons.restore),
                    label: Text('إعادة التعيين'),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: Colors.blue, size: 20),
                ),
                SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  // دوال التنفيذ
  void _saveSettings() {
    // TODO: حفظ الإعدادات في الخادم
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم حفظ الإعدادات بنجاح'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _resetSettings() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('إعادة تعيين الإعدادات'),
          content: Text(
            'هل أنت متأكد من رغبتك في إعادة تعيين جميع الإعدادات إلى القيم الافتراضية؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _performResetSettings();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text('إعادة التعيين'),
            ),
          ],
        );
      },
    );
  }

  void _performResetSettings() {
    setState(() {
      _enableNotifications = true;
      _enableEmailAlerts = true;
      _enableSMSAlerts = true;
      _autoRenewSubscription = true;
      _showArabicOnly = false;
      _defaultCurrency = 'SAR';
      _invoicePrefix = 'INV';
      _invoiceStartNumber = 1001;
      _dueDays = 15;
      _lateFeePercentage = 5.0;
      _sendInvoiceAuto = true;
      _requireTwoFactor = false;
      _requireStrongPassword = true;
      _sessionTimeout = true;
      _sessionTimeoutMinutes = 30;
      _ipRestriction = false;
      _notifyNewContract = true;
      _notifyPaymentReceived = true;
      _notifyPaymentOverdue = true;
      _notifyContractExpiring = true;
      _notifyMaintenanceRequest = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم إعادة تعيين الإعدادات'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _editIPAddresses() {
    // TODO: تنفيذ شاشة تعديل عناوين IP
    print('فتح شاشة تعديل عناوين IP');
  }

  void _backupData() {
    // TODO: تنفيذ نسخ احتياطي
    print('نسخ احتياطي للبيانات');
  }

  void _restoreData() {
    // TODO: تنفيذ استعادة بيانات
    print('استعادة بيانات');
  }

  void _clearTestData() {
    // TODO: تنفيذ مسح بيانات الاختبار
    print('مسح بيانات الاختبار');
  }

  void _viewChangeLog() {
    // TODO: تنفيذ عرض سجل التغييرات
    print('عرض سجل التغييرات');
  }
}
