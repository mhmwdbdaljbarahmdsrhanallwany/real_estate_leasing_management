import 'package:flutter/material.dart';

// شاشة إدارة المؤسسة الرئيسية
// الوظيفة: عرض نظرة عامة على المؤسسة وإحصائياتها
// ترتبط مع: agency_subscriptions.dart, agency_settings.dart, agency_reports.dart

class AgencyHome extends StatefulWidget {
  const AgencyHome({Key? key}) : super(key: key);

  @override
  State<AgencyHome> createState() => _AgencyHomeState();
}

class _AgencyHomeState extends State<AgencyHome> {
  // بيانات المؤسسة (بيانات وهمية)
  final Map<String, dynamic> agencyData = {
    'name': 'شركة الأمل العقارية',
    'type': 'شركة',
    'status': 'نشطة',
    'registrationNumber': '1012345678',
    'taxNumber': '300123456789123',
    'phone': '+966112345678',
    'email': 'info@al-amal.com',
    'address': 'الرياض - حي العليا - شارع الملك فهد',
    'establishmentDate': '2020-01-15',
    'ownerName': 'أحمد محمد',
    'ownerPhone': '+966501234567',
    'ownerEmail': 'ahmed@al-amal.com',
    'subscriptionStatus': 'نشط',
    'subscriptionEndDate': '2024-12-31',
    'totalBuildings': 15,
    'totalUnits': 120,
    'activeContracts': 85,
    'totalRevenue': 450000,
    'occupancyRate': 85,
  };

  // قائمة الموظفين (بيانات وهمية)
  final List<Map<String, dynamic>> employees = [
    {
      'name': 'محمد علي',
      'role': 'مدير المؤسسة',
      'email': 'mohamed@al-amal.com',
      'phone': '+966502345678',
      'status': 'نشط',
    },
    {
      'name': 'سارة أحمد',
      'role': 'محاسب',
      'email': 'sara@al-amal.com',
      'phone': '+966503456789',
      'status': 'نشط',
    },
    {
      'name': 'خالد سعيد',
      'role': 'مشرف عقود',
      'email': 'khaled@al-amal.com',
      'phone': '+966504567890',
      'status': 'نشط',
    },
    {
      'name': 'نورة الكندري',
      'role': 'موظف استقبال',
      'email': 'nora@al-amal.com',
      'phone': '+966505678901',
      'status': 'نشط',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('المؤسسة'),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: _editAgency,
            tooltip: 'تعديل معلومات المؤسسة',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // بطاقة معلومات المؤسسة
            _buildAgencyCard(),

            SizedBox(height: 24),

            // بطاقات الإحصائيات
            Text(
              'إحصائيات المؤسسة',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            _buildStatsGrid(),

            SizedBox(height: 24),

            // الاشتراك
            Text(
              'حالة الاشتراك',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            _buildSubscriptionCard(),

            SizedBox(height: 24),

            // الموظفون
            _buildEmployeesSection(),

            SizedBox(height: 24),

            // إجراءات سريعة
            Text(
              'إجراءات سريعة',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            _buildQuickActions(),

            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // بطاقة معلومات المؤسسة
  Widget _buildAgencyCard() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.business, size: 36, color: Colors.blue),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        agencyData['name'],
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade900,
                        ),
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: agencyData['status'] == 'نشطة'
                                  ? Colors.green.shade50
                                  : Colors.red.shade50,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              agencyData['status'],
                              style: TextStyle(
                                color: agencyData['status'] == 'نشطة'
                                    ? Colors.green
                                    : Colors.red,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            agencyData['type'],
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            _buildInfoRow('رقم السجل', agencyData['registrationNumber']),
            _buildInfoRow('الرقم الضريبي', agencyData['taxNumber']),
            _buildInfoRow('تاريخ التأسيس', agencyData['establishmentDate']),
            _buildInfoRow('الهاتف', agencyData['phone']),
            _buildInfoRow('البريد الإلكتروني', agencyData['email']),
            _buildInfoRow('العنوان', agencyData['address']),
            SizedBox(height: 16),
            Divider(),
            SizedBox(height: 8),
            _buildInfoRow('المالك', agencyData['ownerName']),
            _buildInfoRow('هاتف المالك', agencyData['ownerPhone']),
            _buildInfoRow('بريد المالك', agencyData['ownerEmail']),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(value, style: TextStyle(color: Colors.black87)),
          ),
        ],
      ),
    );
  }

  // شبكة الإحصائيات
  Widget _buildStatsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.4,
      children: [
        _buildStatCard(
          title: 'العمارات',
          value: agencyData['totalBuildings'].toString(),
          icon: Icons.apartment,
          color: Colors.blue,
        ),
        _buildStatCard(
          title: 'الوحدات',
          value: agencyData['totalUnits'].toString(),
          icon: Icons.home_work,
          color: Colors.green,
        ),
        _buildStatCard(
          title: 'العقود النشطة',
          value: agencyData['activeContracts'].toString(),
          icon: Icons.contrast,
          color: Colors.orange,
        ),
        _buildStatCard(
          title: 'نسبة الإشغال',
          value: '${agencyData['occupancyRate']}%',
          icon: Icons.pie_chart,
          color: Colors.purple,
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            SizedBox(height: 12),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  // بطاقة الاشتراك
  Widget _buildSubscriptionCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'الاشتراك الشهري',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: agencyData['subscriptionStatus'] == 'نشط'
                        ? Colors.green.shade50
                        : Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    agencyData['subscriptionStatus'],
                    style: TextStyle(
                      color: agencyData['subscriptionStatus'] == 'نشط'
                          ? Colors.green
                          : Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            LinearProgressIndicator(
              value: 0.7, // 70% من فترة الاشتراك
              backgroundColor: Colors.grey.shade200,
              color: Colors.blue,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'تاريخ البداية: 2024-01-01',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Text(
                  'تاريخ الانتهاء: ${agencyData['subscriptionEndDate']}',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('الإيرادات الشهرية', style: TextStyle(fontSize: 14)),
                Text(
                  '${agencyData['totalRevenue']} ر.س',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _viewSubscriptionDetails,
                    child: Text('تفاصيل الاشتراك'),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _renewSubscription,
                    child: Text('تجديد الاشتراك'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // قسم الموظفين
  Widget _buildEmployeesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'الموظفون',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextButton(onPressed: _viewAllEmployees, child: Text('عرض الكل')),
          ],
        ),
        SizedBox(height: 12),
        Column(
          children: employees.take(3).map((employee) {
            return Card(
              margin: EdgeInsets.only(bottom: 10),
              elevation: 1,
              child: ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.person, color: Colors.blue),
                ),
                title: Text(employee['name']),
                subtitle: Text(employee['role']),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.phone, size: 18),
                      onPressed: () => _callEmployee(employee['phone']),
                    ),
                    IconButton(
                      icon: Icon(Icons.email, size: 18),
                      onPressed: () => _emailEmployee(employee['email']),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
        SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: _addEmployee,
          icon: Icon(Icons.person_add),
          label: Text('إضافة موظف جديد'),
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 48),
          ),
        ),
      ],
    );
  }

  // الإجراءات السريعة
  Widget _buildQuickActions() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _buildQuickAction(
          icon: Icons.receipt_long,
          label: 'الفواتير',
          onTap: _viewInvoices,
        ),
        _buildQuickAction(
          icon: Icons.bar_chart,
          label: 'التقارير',
          onTap: _viewReports,
        ),
        _buildQuickAction(
          icon: Icons.settings,
          label: 'الإعدادات',
          onTap: _openSettings,
        ),
        _buildQuickAction(
          icon: Icons.document_scanner,
          label: 'المستندات',
          onTap: _viewDocuments,
        ),
        _buildQuickAction(
          icon: Icons.support_agent,
          label: 'الدعم الفني',
          onTap: _contactSupport,
        ),
        _buildQuickAction(
          icon: Icons.history,
          label: 'سجل العمليات',
          onTap: _viewHistory,
        ),
      ],
    );
  }

  Widget _buildQuickAction({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Icon(icon, color: Colors.blue, size: 24),
            ),
            SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // دوال التنفيذ
  void _editAgency() {
    // TODO: تنفيذ شاشة تعديل المؤسسة
    print('فتح شاشة تعديل المؤسسة');
  }

  void _viewSubscriptionDetails() {
    // TODO: تنفيذ شاشة تفاصيل الاشتراك
    print('فتح شاشة تفاصيل الاشتراك');
  }

  void _renewSubscription() {
    // TODO: تنفيذ شاشة تجديد الاشتراك
    print('فتح شاشة تجديد الاشتراك');
  }

  void _viewAllEmployees() {
    // TODO: تنفيذ شاشة عرض جميع الموظفين
    print('فتح شاشة جميع الموظفين');
  }

  void _callEmployee(String phone) {
    // TODO: تنفيذ الاتصال بالموظف
    print('الاتصال بـ $phone');
  }

  void _emailEmployee(String email) {
    // TODO: تنفيذ إرسال بريد للموظف
    print('إرسال بريد إلى $email');
  }

  void _addEmployee() {
    // TODO: تنفيذ شاشة إضافة موظف جديد
    print('فتح شاشة إضافة موظف جديد');
  }

  void _viewInvoices() {
    // TODO: تنفيذ شاشة الفواتير
    print('فتح شاشة الفواتير');
  }

  void _viewReports() {
    // TODO: تنفيذ شاشة التقارير
    print('فتح شاشة التقارير');
  }

  void _openSettings() {
    // TODO: تنفيذ شاشة إعدادات المؤسسة
    print('فتح شاشة إعدادات المؤسسة');
  }

  void _viewDocuments() {
    // TODO: تنفيذ شاشة المستندات
    print('فتح شاشة المستندات');
  }

  void _contactSupport() {
    // TODO: تنفيذ شاشة الدعم الفني
    print('فتح شاشة الدعم الفني');
  }

  void _viewHistory() {
    // TODO: تنفيذ شاشة سجل العمليات
    print('فتح شاشة سجل العمليات');
  }
}
